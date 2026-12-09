proc print data=tl.trade_raw;

    where market='nyse'
      and RptDate=202610
      and Sp500='Y'
      and OrderSize=0
      and OrderType='M';

    var PctExctdAtQuotOrBetter
        PctExctdPI
        WghtdAvgExctnTime;

run;
%let pct_factor=100;

data tl.trade_valid tl.invalid_records;

    set tl.trade_raw;

    length order_category $25
           order_type_name $25
           stock_category $15
           quality_issue $100;


    if missing(RprtEntityCd)
       or missing(RptDate)
       or missing(OrderSize)
       or Sp500 not in ('Y','N')
       or OrderType not in ('M','ML')
    then do;

        quality_issue='Invalid category or key';
        output tl.invalid_records;
        delete;

    end;

    

    report_month = input(put(RptDate,6.),yymmn6.);
    format report_month yymmdd10.;

   

    execution_time_ms = WghtdAvgExctnTime;

    quote_or_better_pct =
        PctExctdAtQuotOrBetter * &pct_factor.;

    price_improvement_pct =
        PctExctdPI * &pct_factor.;

    effective_spread_pct =
        AvgEffctvSprdPct * &pct_factor.;

    spread_ratio_pct =
        AvgEFQPct * &pct_factor.;


    if (not missing(execution_time_ms)
        and execution_time_ms < 0)

       or (not missing(quote_or_better_pct)
           and (quote_or_better_pct < 0
                or quote_or_better_pct > 100))

       or (not missing(price_improvement_pct)
           and (price_improvement_pct < 0
                or price_improvement_pct > 100))

       or missing(report_month)

    then do;

        quality_issue='Invalid metric or date';
        output tl.invalid_records;
        delete;

    end;

    

    select (OrderSize);

        when (0)
            order_category='Under $250';

        when (250)
            order_category='$250 - $1K';

        when (1000)
            order_category='$1K - $5K';

        when (5000)
            order_category='$5K - $10K';

        when (10000)
            order_category='$10K - $20K';

        when (20000)
            order_category='$20K - $50K';

        when (50000)
            order_category='$50K - $200K';

        when (199999)
            order_category='All under $200K';

        when (200000)
            order_category='$200K and above';

        otherwise do;

            quality_issue='Unknown order size';
            output tl.invalid_records;
            delete;

        end;

    end;

    

    if OrderType='M' then
        order_type_name='Market Order';

    else if OrderType='ML' then
        order_type_name='Marketable Limit Order';

    

    if Sp500='Y' then
        stock_category='S&P 500';

    else
        stock_category='Non S&P 500';

   

    is_aggregate = (OrderSize=199999);

    

    missing_metrics = nmiss(
        execution_time_ms,
        quote_or_better_pct,
        price_improvement_pct,
        effective_spread_pct
    );

    

    if not missing(execution_time_ms) then
        log_execution_time=log(1+execution_time_ms);

    output tl.trade_valid;

run;
title 'TradeLens Data Quality Report';

proc sql;

    select count(*) as raw_records
    from tl.trade_raw;

    select count(*) as valid_records
    from tl.trade_valid;

    select count(*) as invalid_records
    from tl.invalid_records;

    select count(*) as aggregate_records
    from tl.trade_valid
    where is_aggregate=1;

    select count(*) as missing_metric_records
    from tl.trade_valid
    where missing_metrics > 0;

quit;

title;
proc print data=tl.trade_valid(obs=10);

    var market
        report_month
        stock_category
        order_category
        order_type_name
        execution_time_ms
        quote_or_better_pct
        price_improvement_pct;

run;


proc sql;

    create table tl.duplicate_keys as

    select market,
           RprtEntityCd,
           RptDate,
           Sp500,
           OrderType,
           OrderSize,
           count(*) as duplicate_count

    from tl.trade_valid

    group by market,
             RprtEntityCd,
             RptDate,
             Sp500,
             OrderType,
             OrderSize

    having count(*) > 1;

quit;




proc sql;

    create table tl.trade_clean as

    select a.*

    from tl.trade_valid as a

    left join tl.duplicate_keys as b

    on a.market=b.market
    and a.RprtEntityCd=b.RprtEntityCd
    and a.RptDate=b.RptDate
    and a.Sp500=b.Sp500
    and a.OrderType=b.OrderType
    and a.OrderSize=b.OrderSize

    where missing(b.duplicate_count);

quit;




title 'TradeLens Final Data Quality Report';

proc sql;

    select count(*) as raw_records
    from tl.trade_raw;

    select count(*) as invalid_records
    from tl.invalid_records;

    select count(*) as duplicate_groups
    from tl.duplicate_keys;

    select count(*) as cleaned_records
    from tl.trade_clean;

    select count(*) as analysis_records
    from tl.trade_clean
    where is_aggregate=0;

quit;

title;

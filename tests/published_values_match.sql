-- 表の値が、国立社会保障・人口問題研究所の公表値と一致する。
-- 1 行が 1 つの公表値。source_url は値が載っている公表資料、expected は資料の値、
-- actual は表から同じ条件で読んだ値。値が違う行と、表に行が無い (actual が NULL) 行を返す。
-- 公表値を足すときは、資料で値を確かめてから行を足す。
with prefectures as (
    select left(city_code, 2) as prefecture_code, year, sum(population) as population
    from {{ ref('population_by_city') }}
    where area_level = 'prefecture'
    group by all
),

published (label, source_url, expected, actual) as (
    values
    (
        '2020年の総人口（47都道府県の合計）',
        'https://www.ipss.go.jp/pp-shicyoson/j/shicyoson23/2gaiyo_hyo/kekkahyo1.xlsx',
        126146099,
        (select sum(population) from prefectures where year = 2020)
    ),
    (
        '2050年の総人口（47都道府県の合計）',
        'https://www.ipss.go.jp/pp-shicyoson/j/shicyoson23/2gaiyo_hyo/kekkahyo1.xlsx',
        104686386,
        (select sum(population) from prefectures where year = 2050)
    ),
    (
        '2050年の東京都の総人口',
        'https://www.ipss.go.jp/pp-shicyoson/j/shicyoson23/2gaiyo_hyo/kekkahyo1.xlsx',
        14399144,
        (select population from prefectures where year = 2050 and prefecture_code = '13')
    ),
    (
        '2050年の秋田県の総人口',
        'https://www.ipss.go.jp/pp-shicyoson/j/shicyoson23/2gaiyo_hyo/kekkahyo1.xlsx',
        560429,
        (select population from prefectures where year = 2050 and prefecture_code = '05')
    )
)

select label, source_url, expected, actual
from published
where actual is distinct from expected

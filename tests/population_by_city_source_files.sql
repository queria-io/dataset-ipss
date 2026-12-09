-- population の各行の source_sha256 が source_files にあること
select p.source_sha256
from {{ ref('population_by_city') }} p
anti join {{ ref('source_files') }} f on f.sha256 = p.source_sha256

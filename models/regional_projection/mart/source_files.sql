select source_url, page_url, sha256, bytes, media_type, retrieved_at, etag, last_modified
from {{ ref('stg_source_file') }}
order by source_url, retrieved_at

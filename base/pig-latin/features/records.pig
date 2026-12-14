-- Named record schema with title and pages fields
books = LOAD 'books.tsv' USING PigStorage('\t')
    AS (title:chararray, pages:int);

summaries = FOREACH books GENERATE
    CONCAT(title, ' (', (chararray)pages, ' pages)') AS summary;

-- For ('SICP', 657), outputs 'SICP (657 pages)'
DUMP summaries;

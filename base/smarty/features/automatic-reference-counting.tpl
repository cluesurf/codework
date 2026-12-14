{* PHP host runtime deterministically frees objects when refcount hits zero *}
{$first = $trackedBuffer}
{$second = $first}
{$first = null}
{* Buffer stays alive via $second until cleared below *}
{$second = null}
<p>Released deterministically</p>

vim9script

var job = job_start(['sh', '-c', 'echo 21'], {
    mode: 'nl',
    out_io: 'pipe',
})
var ch = job_getchannel(job)
var received = str2nr(ch_read(ch))
echo received * 2

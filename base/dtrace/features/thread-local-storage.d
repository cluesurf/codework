/* self-> variables give each OS thread an independent counter */
syscall::read:entry
{
    self->counter += 1;
}

syscall::read:return
/self->counter >= 3/
{
    printf("tid=%d counter=%d\n", tid, self->counter);
}

/* Transparent typedef alias for a 2D coordinate record */
typedef struct point_2d {
    int64_t x;
    int64_t y;
} Point2D;

Point2D point;

BEGIN
{
    point.x = 3;
    point.y = 4;
    this->manhattan = point.x + point.y;
    printf("manhattan = %lld\n", this->manhattan);
    exit(0);
}

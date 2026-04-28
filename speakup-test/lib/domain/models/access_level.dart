/// Order matters: free.index < pro.index — используется для сравнения уровней.
enum AccessLevel {
  free,
  pro;

  bool operator >=(AccessLevel other) => index >= other.index;
}

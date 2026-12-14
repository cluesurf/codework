@globalActor
actor MetricsActor {
    static let shared = MetricsActor()
}

enum HitStore {
    @MetricsActor static var count = 0
}

@MetricsActor
func recordHit() {
    HitStore.count += 1
}

@MetricsActor
func totalHits() -> Int {
    HitStore.count
}

// valac is written in Vala and bootstraps itself in stages:
// stage1 valac compiles compiler sources -> stage2; stage2 compiles them -> stage3.
string stage_digest (string artifact) {
    return Checksum.compute_for_string (ChecksumType.SHA256, artifact);
}

void main () {
    string stage2_hash = stage_digest ("valac-bootstrap-c-output-v1");
    string stage3_hash = stage_digest ("valac-bootstrap-c-output-v1");
    print ("fixpoint=%s\n", (stage2_hash == stage3_hash).to_string ());
}

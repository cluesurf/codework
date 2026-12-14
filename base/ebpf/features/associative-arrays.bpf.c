#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

struct {
    __uint(type, BPF_MAP_TYPE_HASH);
    __uint(max_entries, 16);
    __type(key, char[8]);
    __type(value, __u32);
} scores SEC(".maps");

SEC("xdp")
int update_scores(struct xdp_md *ctx) {
    char k_ada[8] = "ada", k_lin[8] = "lin", k_sam[8] = "sam";
    __u32 v_ada = 95, v_lin = 88, v_sam = 91, v_lin_next = 92;
    bpf_map_update_elem(&scores, k_ada, &v_ada, BPF_ANY);
    bpf_map_update_elem(&scores, k_lin, &v_lin, BPF_ANY);
    bpf_map_update_elem(&scores, k_sam, &v_sam, BPF_ANY);
    bpf_map_update_elem(&scores, k_lin, &v_lin_next, BPF_EXIST);
    __u32 *found = bpf_map_lookup_elem(&scores, k_lin);
    return (found && *found == 92) ? XDP_PASS : XDP_DROP;
}

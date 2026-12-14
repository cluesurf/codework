module.exports = grammar({
  name: 'packet_fsm',
  rules: {
    start: $ => $.ethernet_header,
    ethernet_header: $ => seq(
      field('dst', /[0-9a-fA-F:]{17}/),
      field('src', /[0-9a-fA-F:]{17}/),
      choice(
        seq(field('ether_type', '0x0800'), $.parse_ipv4),
        field('ether_type', /0x[0-9a-fA-F]{4}/),
      ),
    ),
    parse_ipv4: $ => seq('ipv4', field('payload', /[0-9a-fA-F]+/)),
  },
});

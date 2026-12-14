# Upstream example excerpt: examples/scripts/toy.py
from proto_language.constraint import gc_content_constraint, max_homopolymer_constraint
from proto_language.core import Constraint, Construct, Program, Segment
from proto_language.generator import RandomNucleotideGenerator, RandomNucleotideGeneratorConfig
from proto_language.optimizer import MCMCOptimizer, MCMCOptimizerConfig


def build_program() -> Program:
    seq1 = Segment(length=100, sequence_type="dna")
    construct = Construct([seq1])
    uniform_gen = RandomNucleotideGenerator(RandomNucleotideGeneratorConfig())
    uniform_gen.assign(seq1)
    gc_constraint = Constraint(
        inputs=[seq1],
        function=gc_content_constraint,
        function_config={"min_gc": 40, "max_gc": 60},
    )
    homopolymer_constraint = Constraint(
        inputs=[seq1],
        function=max_homopolymer_constraint,
        function_config={"max_length": 5},
    )
    optimizer = MCMCOptimizer(
        constructs=[construct],
        generators=[uniform_gen],
        constraints=[gc_constraint, homopolymer_constraint],
        config=MCMCOptimizerConfig(
            num_results=1,
            proposals_per_result=1,
            num_steps=100,
            max_temperature=1.0,
        ),
    )
    return Program(optimizers=[optimizer], num_results=1)

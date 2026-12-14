module csv;

import std::core::string;

fn String format(String[] items) => string::tjoin(items, ",");

module tsv;

import std::core::string;

fn String format(String[] items) => string::tjoin(items, "\t");

module namespaces_demo;

import std::io;
import csv;
import tsv;

fn void main()
{
	@pool()
	{
		String[2] row = { "a", "b" };
		io::printn(csv::format(&row));
		io::printn(tsv::format(&row));
	};
}

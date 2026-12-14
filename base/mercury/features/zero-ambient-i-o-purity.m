:- module zero_ambient_i_o_purity.
:- interface.

% No io::di/io::uo state is threaded here, so clock, filesystem, and
% environment primitives are statically unavailable inside normalize_name/1.
:- func normalize_name(string) = string.

:- implementation.
:- import_module string.

normalize_name(Raw) = string.to_lower(string.strip(Raw)).

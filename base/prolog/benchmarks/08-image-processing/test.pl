:- consult(code).

main :-
    current_prolog_flag(argv, Argv),
    parse_args(Argv, InputPpm, OutputPgm, OutW, OutH, Workers),
    run_image_processing(InputPpm, OutputPgm, OutW, OutH, Workers),
    halt(0).

parse_args([InAtom, OutAtom, WAtom, HAtom | Rest], InFile, OutFile, OutW, OutH, Workers) :-
    !,
    atom_string(InAtom, InFile),
    atom_string(OutAtom, OutFile),
    catch(atom_number(WAtom, OutW), _, fail),
    catch(atom_number(HAtom, OutH), _, fail),
    integer(OutW), OutW >= 1,
    integer(OutH), OutH >= 1,
    (   Rest = [WorkersAtom | _],
        catch(atom_number(WorkersAtom, WVal), _, fail),
        integer(WVal), WVal >= 1
    ->  Workers = WVal
    ;   Workers = 1
    ).
parse_args(_, _, _, _, _, _) :-
    format(user_error, 'Usage: main.pl <input_ppm> <output_pgm> <out_width> <out_height> [workers]~n', []),
    halt(1).

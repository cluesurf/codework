% Explicit vertex and fragment stage functions composed in one module
typedef struct { stage, entry } Stage_Type;

define vs_main(pos)
{
   return [pos[0], pos[1], 0.0, 1.0];
}

define fs_main(clip_pos)
{
   return [1.0, 0.5, 0.0, 1.0];
}

define make_stage(stage_name, handler)
{
   variable stage_entry = @Stage_Type;
   stage_entry.stage = stage_name;
   stage_entry.entry = handler;
   return stage_entry;
}

variable vertex_stage = make_stage("vertex", &vs_main);
variable fragment_stage = make_stage("fragment", &fs_main);
variable clip = (@vertex_stage.entry)([0.25, -0.5]);
variable color = (@fragment_stage.entry)(clip);
vmessage("clip=(%.2f, %.2f, %.1f, %.1f) color=(%.1f, %.1f, %.1f, %.1f)",
         clip[0], clip[1], clip[2], clip[3], color[0], color[1], color[2], color[3]);

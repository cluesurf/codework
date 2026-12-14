public function long of_dotnet_arraylist_size ();
DotNetAssembly lnv_asm
DotNetObject lnv_list

lnv_asm = CREATE DotNetAssembly
lnv_list = CREATE DotNetObject
lnv_asm.LoadWithDotNetCore("System.Collections.NonGeneric")
lnv_asm.CreateInstance("System.Collections.ArrayList", lnv_list)
lnv_list.Add("alpha")
lnv_list.Add("beta")
RETURN lnv_list.Count
end function

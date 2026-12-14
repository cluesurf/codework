BindGlobal("PORT", 8080);
nextPort := PORT + 1;
Print(nextPort, "\n");

# Reassigning a read-only global raises an error at runtime
res := CALL_WITH_CATCH(function() PORT := 9090; end, []);
Print(res[1], "\n");

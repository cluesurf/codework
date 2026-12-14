OK1_TRUE:   	
OK2_TRUE:   	
CALL_PROCESS:
 	   	
OK1_FALSE:    
OK2_TRUE:   	
CALL_PROCESS:
 	   	
FLOW:
EXIT:
HALT:
MARK_PROCESS:
     	
OK2_SLOT:   	
SWAP: 
	SAVE_OK2:		 OK1_SLOT:    
SWAP: 
	SAVE_OK1:		 OK1_SLOT:    
LOAD_OK1:			JZ_ERR1:
	   	 
OK2_SLOT:   	
LOAD_OK2:			JZ_ERR2:
	   		
PUSH_111:   		 				
IO_OUT:	
PRINT_o:  PUSH_107:   		 	 		
IO_OUT:	
PRINT_k:  JMP_CLEANUP:
 
 	  
MARK_ERR1:
    	 
PUSH_101:   		  	 	
IO_OUT:	
PRINT_e:  PUSH_114:   			  	 
IO_OUT:	
PRINT_r:  PUSH_114:   			  	 
IO_OUT:	
PRINT_r:  PUSH_49:   		   	
IO_OUT:	
PRINT_1:  JMP_CLEANUP:
 
 	  
MARK_ERR2:
    		
PUSH_101:   		  	 	
IO_OUT:	
PRINT_e:  PUSH_114:   			  	 
IO_OUT:	
PRINT_r:  PUSH_114:   			  	 
IO_OUT:	
PRINT_r:  PUSH_50:   		  	 
IO_OUT:	
PRINT_2:  JMP_CLEANUP:
 
 	  
MARK_CLEANUP:
   	  
PUSH_43:   	 	 		
IO_OUT:	
PRINT_43:  PUSH_99:   		   		
IO_OUT:	
PRINT_c:  PUSH_108:   		 		  
IO_OUT:	
PRINT_l:  PUSH_101:   		  	 	
IO_OUT:	
PRINT_e:  PUSH_97:   		    	
IO_OUT:	
PRINT_a:  PUSH_110:   		 			 
IO_OUT:	
PRINT_n:  PUSH_101:   		  	 	
IO_OUT:	
PRINT_e:  PUSH_100:   		  	  
IO_OUT:	
PRINT_d:  PUSH_10:   	 	 
IO_OUT:	
PRINT_NL:  RET:
	

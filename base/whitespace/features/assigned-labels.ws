MODE_1:   	
CALL_DISPATCH:
 	   	
MODE_2:   	 
CALL_DISPATCH:
 	   	
FLOW:
EXIT:
HALT:
MARK_DISPATCH:
     	
CHECK_MODE_1:   	
SUB:	  	JZ_ASSIGN_200:
	   	 
TARGET_ADDR:   	
LABEL_300_ID:   	  	 		  
STORE_TARGET:		 JMP_BRANCH:
 
  		
MARK_ASSIGN_200:
    	 
TARGET_ADDR:   	
LABEL_200_ID:   		  	   
STORE_TARGET:		 MARK_BRANCH:
    		
TARGET_ADDR:   	
LOAD_TARGET:			CMP_200:   		  	   
SUB:	  	JZ_LABEL_200:
	 		  	   
JMP_LABEL_300:
 
	  	 		  
LABEL_200:
  		  	   
RESULT_ADDR:   	 
RESULT_FAST:   		  	   
STORE_RESULT:		 PUSH_102:   		  		 
IO_OUT:	
PRINT_f:  PUSH_97:   		    	
IO_OUT:	
PRINT_a:  PUSH_115:   			  		
IO_OUT:	
PRINT_s:  PUSH_116:   			 	  
IO_OUT:	
PRINT_t:  CALL_PRINT_PATH:
 	 	  
RET:
	
LABEL_300:
  	  	 		  
RESULT_ADDR:   	 
RESULT_SLOW:   	  	 		  
STORE_RESULT:		 PUSH_115:   			  		
IO_OUT:	
PRINT_s:  PUSH_108:   		 		  
IO_OUT:	
PRINT_l:  PUSH_111:   		 				
IO_OUT:	
PRINT_o:  PUSH_119:   			 			
IO_OUT:	
PRINT_w:  CALL_PRINT_PATH:
 	 	  
RET:
	
MARK_PRINT_PATH:
   	  
PUSH_95:   	 					
IO_OUT:	
PRINT_95:  PUSH_112:   			    
IO_OUT:	
PRINT_p:  PUSH_97:   		    	
IO_OUT:	
PRINT_a:  PUSH_116:   			 	  
IO_OUT:	
PRINT_t:  PUSH_104:   		 	   
IO_OUT:	
PRINT_h:  PUSH_10:   	 	 
IO_OUT:	
PRINT_NL:  RET:
	

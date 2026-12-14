LOG_LEN_ADDR:    
INIT_ZERO:    
INIT_LOG:		 ARG_POS_4:   	  
CALL_RECORD_SIGN:
 	   	
ARG_ZERO:    
CALL_RECORD_SIGN:
 	   	
ARG_NEG_9:  		  	
CALL_RECORD_SIGN:
 	   	
FLOW:
EXIT:
HALT:
MARK_RECORD_SIGN:
     	
DUP: 
 JZ_ZERO:
	   	 
DUP: 
 JN_NEG:
		  		
DROP: 

TAG_POS:   	
CALL_APPEND_LOG:
 	 	  
PUSH_112:   			    
IO_OUT:	
PRINT_p:  PUSH_111:   		 				
IO_OUT:	
PRINT_o:  PUSH_115:   			  		
IO_OUT:	
PRINT_s:  PUSH_10:   	 	 
IO_OUT:	
PRINT_NL:  RET:
	
MARK_ZERO:
    	 
DROP: 

TAG_ZERO:    
CALL_APPEND_LOG:
 	 	  
PUSH_122:   				 	 
IO_OUT:	
PRINT_z:  PUSH_101:   		  	 	
IO_OUT:	
PRINT_e:  PUSH_114:   			  	 
IO_OUT:	
PRINT_r:  PUSH_111:   		 				
IO_OUT:	
PRINT_o:  PUSH_10:   	 	 
IO_OUT:	
PRINT_NL:  RET:
	
MARK_NEG:
    		
DROP: 

TAG_NEG:  		
CALL_APPEND_LOG:
 	 	  
PUSH_110:   		 			 
IO_OUT:	
PRINT_n:  PUSH_101:   		  	 	
IO_OUT:	
PRINT_e:  PUSH_103:   		  			
IO_OUT:	
PRINT_g:  PUSH_10:   	 	 
IO_OUT:	
PRINT_NL:  RET:
	
MARK_APPEND_LOG:
   	  
LOG_LEN_ADDR:    
LOAD_LEN:			LOG_BASE:   	 	 
ADD:	   SWAP: 
	STORE_ENTRY:		 LOG_LEN_ADDR:    
LOG_LEN_ADDR:    
LOAD_LEN:			INC_1:   	
ADD:	   SAVE_LEN:		 RET:
	

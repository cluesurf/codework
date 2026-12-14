POW_ACC_1:   	
POW_EXP_100:   		  	  
MARK_POW_LOOP:
     	
DUP: 
 JZ_POW_DONE:
	   	 
SWAP: 
	BASE_2:   	 
MUL:	  
SWAP: 
	DEC_1:   	
SUB:	  	JMP_POW_LOOP:
 
   	
MARK_POW_DONE:
    	 
DROP: 

IO_OUT:	
PRINT_POW: 	PUSH_NL:   	 	 
IO_OUT:	
PRINT_NL:  FACT_ACC_1:   	
FACT_N_30:   				 
MARK_FACT_LOOP:
    		
DUP: 
 JZ_FACT_DONE:
	  	  
SWAP: 
	COPY_N: 	  	
MUL:	  
SWAP: 
	DEC_1:   	
SUB:	  	JMP_FACT_LOOP:
 
  		
MARK_FACT_DONE:
   	  
DROP: 

IO_OUT:	
PRINT_FACT: 	PUSH_NL:   	 	 
IO_OUT:	
PRINT_NL:  FLOW:
EXIT:
HALT:

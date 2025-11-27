for i=1:5
RH(i)=0.16+(i/5)*(.2-.16); %temperature (K)
P_cell(i)=3+(i/5)*(6-3); %pressure (Pa)
T_P(i)=973+(i/5)*(1273-973); 
channel = ddeinit('EES','DDE'); %open a DDE channel with EES
clipboard('copy',[num2str(RH(i)),', ',num2str(P_cell(i)),', ',num2str(T_P(i))]); %copy the inputs to the clipboard as a string
rc = ddeexec(channel,'[Solve]'); %solve the equations in EES
A=str2num(clipboard('paste')); %copy the output from the clipboard & convert to number
ETA_exCHP(i)=A(1,1);
C_dot_total(i)=A(1,2);
ddeterm(channel); %terminate the DDE channel'
end
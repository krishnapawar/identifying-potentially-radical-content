% code for testing model
clear
str = input('Enter Tweet','s');
%%
b = lower(str); %Convert string to lowercase
   
%p1=strsplit(tweet2);
%%
 p = [".","?","!",",",";","...","-","–","—",":"];
c = replace(b,p,""); %Remove some punctuation marks.

%%
load npwords;
new  = ' -1 ';
new2 = ' +1 ';
newStr  = replace(c,negativewords,new); % Find and replace substrings in string array
newstr4 = replace(newStr,positivewords,new2);
%%
expression = '[a-z]'; %'[a-z]' matches a single character in the range of a through z.
replace = '0 ';

newStr5 = regexprep(newstr4,expression,replace);
%%
 r=strrep(newStr5,'@',''); %replaces all occurrences of @ in newStr5 with ''.
 r=strrep(r,'/','');
 r=strrep(r,'&','');
 r=strrep(r,'=','');
 r=strrep(r,'%','');
 r=strrep(r,'(','');
 r=strrep(r,')','');
 r=strrep(r,'#','');
 r=strrep(r,'_','');
 r=strrep(r,'*','');
 %% final
 expression = '[2-9]'; %'[2-9]' matches a single character in the range of 2 through 9.
replace = ' ';
newStr8 = regexprep(r,expression,replace);
%%
%%final
senti = zeros(1,100);
p1 = strsplit(newStr8);
pa=string(p1);
[r,c]= size(pa);
senti(1,1:c) = pa;
senti(isnan(senti)) = [0];
%%
load NNtrr;
Y = sim(NNsenti1,senti');
%%
Y=sum(senti);
if Y>=1
   helpdlg('radical');
else
   helpdlg('non-radical radical');
  end

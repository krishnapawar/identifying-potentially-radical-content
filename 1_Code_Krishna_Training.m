%% new code for training
clear
clc
load tweet;
load target;
load npwords;%load database of positive and negative sentiments
    new  = ' -1 ';
    new2 = ' +1 ';
%%
    tweet2 = lower(tweet); %Convert string to lowercase
    
%p1=strsplit(tweet2);
%%
tweet3 = erasePunctuation(tweet2);%Remove some punctuation marks.


%%
newstr  = replace(tweet3,negativewords,new); % Find and replace substrings in string array
newstr4 = replace(newstr,positivewords,new2);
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
senti = zeros(997);
for i = 1:997    
a1 = newStr8(i,1);
p1 = strsplit(a1);
[r,c]= size(p1);
senti(i,1:c) = p1;
end
senti( :, all( ~any( senti ), 1 ) ) = []; % to remove all columns containing only zeros

%% testing and training data
testdataip = senti(901:997,:);
testdataop = target(901:997,:);
traindataip = senti(1:900,:);
traindataop = target(1:900,:);

%% NN training/testing

reTrain = false;
if reTrain || ~exist('NNterror2.mat', 'file')
    NNterror = newfit(traindataip', traindataop',[20 10]);


%{
function conjugate_gradient(trinp', trout'); %defining function variables
if nargin==0  %no stored variables
        % define starting point
        x0 = [0 0]';
    elseif nargin==1
        % if a single input argument is provided, it is a user-defined starting
        % point.
        x0 = varargin{1}; %vararging allows a function to take any number of variables as arguements
    else
        error('Incorrect number of input arguments.')
    end
    % termination tolerance
    tol = 1e-6; %till what value you need to measure the cost function
    % maximum number of allowed iterations
    maxiter = 1000;
    % minimum allowed perturbation
    dxmin = 1e-6; %this is the minimum value of resolution among errors or cost function
    % step size 
    alpha = 0.1;
    % initialize gradient norm, optimization vector, iteration counter, perturbation
    gnorm = inf; x = x0; niter = 0; dx = inf;
    % define the objective function or cost functioin i.e. mse:
    f = @(x1,x2) 1/n(sum(x1-x2)^2);
    % redefine objective function syntax for use with optimization:
    f2 = @(x) f(x(1),x(2));
    % gradient descent algorithm:
    while and(gnorm>=tol, and(niter <= maxiter, dx >= dxmin))
        % calculate gradient:
        g = grad(x);
        gnorm = norm(g);
        % take step:
        xnew = x - alpha*g;
        % check step
        if ~isfinite(xnew)
            display(['Number of iterations: ' num2str(niter)]) %number to string to print
            error('x is inf or NaN') %NaN: Not a number
        end
        % update termination metrics
        niter = niter + 1;
        dx = norm(xnew-x);
        x = xnew;
        
    end
    xopt = x;
    fopt = f2(xopt); %return value of function
    niter = niter - 1;
    function g = grad(x);   
end
%}

[NNterror,Tr] = trainbr(NNterror, traindataip', traindataop');
%save NNterror.mat

view(NNterror)

else
load NNterror.mat
end

open confusionchart.fig

set to = -to XXX-XXX-XXX  rem private email
set f = -f XXX-XXX-XXX  rem private email
set u = -u XXX-XXX-XXX  rem private email
set pw = -pw XXX-XXX-XXX  rem password

set attach = -attach blat.dll
set server = -server smtp.gmail.com

set subject = -subject "Testing blat"
set body = -body "Testing blat body"
set debug = -debug

blat - %to % %f % %u % %pw % %subject % %body % %server % %attach % %debug %
pause
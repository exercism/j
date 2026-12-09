sep    =: (rplc&((',',CRLF) ;every <' '))
valid  =: #~ e.&(''' ', AlphaNum_j_)
unquote=: ]`}:`}.`(}:@}.) @. (#.@(''''&=)@({. , {:))

clean=: valid@tolower@sep
split=: unquote each @ cutnames_j_ @ clean 
count=: ({. ,. <@#)/.~

count_words=: count @: (unquote each) @ split



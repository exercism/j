foldl  =: {{ if. 0 = # y do. x else. (x u {. y) u foldl }. y end. }}
foldr  =: {{ if. 0 = # y do. x else. (x u foldr }. y) u {. y end. }}
append =: {{ y ,~ foldr x }}
concat =: {{ (0$0) (append~ >) foldr y }}
reverse=: {{ (0$0) ,~ foldl y }}
length =: {{ 0 >:@[ foldl y }}
map    =: {{ (0$0) (,~ u) foldr y }}
filter =: {{ (0$0) ((#~ u)@] , [) foldr y }}

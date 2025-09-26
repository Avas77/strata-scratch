select 
    DISTINCT uf.user_id,
    up.page_id
from users_friends AS uf
INNER JOIN users_pages AS up ON uf.friend_id = up.user_id
LEFT JOIN users_pages AS self_up 
    ON self_up.user_id = uf.user_id AND self_up.page_id = up.page_id
WHERE self_up.user_id IS NULL;
--select * from cat_usershomestores
--select * from Cat_ArtistHomeStores

truncate table Cat_AllUsersHomeStores

insert into Cat_AllUsersHomeStores(id_user,id_store)
select id_user,id_store from cat_usershomestores

insert into Cat_AllUsersHomeStores(id_user,id_store)
select a.id_user,b.id_store from tbl_allusers a 
left join  Cat_ArtistHomeStores b on a.id_artist = b.id_artist
where not a.id_artist is null and not b.id_artist is null order by a.id_artist



truncate table tbl_allusers

insert into tbl_allusers(id_User,id_Artist,cUser,cPassword,cMail,cNameUser,id_Profile,id_Position,cCellPhone,dBirthday,dInitDate,dEndDate,dDateAdd,id_UserAdd,id_UserArtistPrevius,
bViewEveryoneInfo,bBonusForPrivateParty,iCodeDoor)
select id_User,null,cUser,cPassword,cMail,cNameUser,id_Profile,id_Position,cCellPhone,dBirthday,dInitDate,dEndDate,dDateAdd,id_UserAdd,null,0,0,null
from tbl_users


insert into tbl_allusers(id_Artist,cUser,cPassword,cMail,cNameUser,id_Profile,id_Position,cCellPhone,dBirthday,dInitDate,dEndDate,dDateAdd,id_UserAdd,id_UserArtistPrevius,
bViewEveryoneInfo,bBonusForPrivateParty,iCodeDoor)
select a.id_Artist,cUser,cPassword,a.cMail,cNameArtist,2,id_Position,cCellPhone,dBirthday,a.dInitDate,a.dEndDate,dDateAdd,2,a.id_User,0,1,null
from tbl_users_artist a
left join cat_artists b on a.id_artist = b.id_artist
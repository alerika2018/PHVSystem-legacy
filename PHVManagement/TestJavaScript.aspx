<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TestJavaScript.aspx.cs" Inherits="PHVManagement.TestJavaScript" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <script type="text/javascript">

        //Setup



        function lookUpProfile(name, prop) {
            var i, j, k;

            var contacts = [
                {
                    "firstName": "Akira",
                    "lastName": "Laine",
                    "number": "0543236543",
                    "likes": ["Pizza", "Coding", "Brownie Points"]
                },
                {
                    "firstName": "Harry",
                    "lastName": "Potter",
                    "number": "0994372684",
                    "likes": ["Hogwarts", "Magic", "Hagrid"]
                },
                {
                    "firstName": "Sherlock",
                    "lastName": "Holmes",
                    "number": "0487345643",
                    "likes": ["Intriguing Cases", "Violin"]
                },
                {
                    "firstName": "Kristian",
                    "lastName": "Vos",
                    "number": "unknown",
                    "likes": ["JavaScript", "Gaming", "Foxes"]
                }
            ];


            for (var x = 0; x < contacts.length; x++) {
                if (contacts[x].firstName === name) {
                    if (contacts[x].hasOwnProperty(prop)) {
                        return contacts[x][prop];
                        console.log(contacts[x][prop]);
                    } else {
                        console.log("No such property");
                        return "No such property";
                    }
                }
            }
            return "No such contact";
        }
        


    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <input type="button" onclick="lookUpProfile('Akira', 'likes')" value="test" />
        </div>
    </form>
</body>
</html>

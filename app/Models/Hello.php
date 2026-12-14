<?php

namespace App\Models;

use PDO;

class Hello
{
    public function __construct(private PDO $db)
    {
    }

    public function findMereo(): ?array
    {
        $statement = $this->db->prepare(
            'SELECT id, nom FROM user WHERE LOWER(nom) = LOWER(:nom) LIMIT 1'
        );
        $statement->execute(['nom' => 'mereo']);
        $user = $statement->fetch(PDO::FETCH_ASSOC);

        return $user === false ? null : $user;
    }
}

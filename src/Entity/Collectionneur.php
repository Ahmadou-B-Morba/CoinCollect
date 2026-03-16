<?php

namespace App\Entity;

use App\Repository\CollectionneurRepository;
use Doctrine\ORM\Mapping as ORM;

#[ORM\Entity(repositoryClass: CollectionneurRepository::class)]
class Collectionneur
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\Column(length: 255)]
    private ?string $collect_nom = null;

    #[ORM\Column(length: 255)]
    private ?string $collect_prenom = null;

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getCollectNom(): ?string
    {
        return $this->collect_nom;
    }

    public function setCollectNom(string $collect_nom): static
    {
        $this->collect_nom = $collect_nom;

        return $this;
    }

    public function getCollectPrenom(): ?string
    {
        return $this->collect_prenom;
    }

    public function setCollectPrenom(string $collect_prenom): static
    {
        $this->collect_prenom = $collect_prenom;

        return $this;
    }
}

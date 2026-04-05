<?php

namespace App\Entity;

use App\Entity\Collectionneur;
use App\Repository\PieceRepository;
use Doctrine\ORM\Mapping as ORM;
use Doctrine\Common\Collections\ArrayCollection;
use Doctrine\Common\Collections\Collection;

#[ORM\Entity(repositoryClass: PieceRepository::class)]
class Piece
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\Column(length: 255)]
    private ?string $piece_lib = null;

    #[ORM\Column]
    private ?float $piece_val_mon = null;

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getPieceLib(): ?string
    {
        return $this->piece_lib;
    }

    public function setPieceLib(string $piece_lib): static
    {
        $this->piece_lib = $piece_lib;

        return $this;
    }

    public function getPieceValMon(): ?float
    {
        return $this->piece_val_mon;
    }

    public function setPieceValMon(float $piece_val_mon): static
    {
        $this->piece_val_mon = $piece_val_mon;

        return $this;
    }

    #[ORM\ManyToOne]
    #[ORM\JoinColumn(nullable: true)]
    private ?Collectionneur $createdBy = null;

    public function getCreatedBy(): ?Collectionneur
    {
        return $this->createdBy;
    }

    public function setCreatedBy(?Collectionneur $createdBy): static
    {
        $this->createdBy = $createdBy;
        return $this;
    }

    #[ORM\OneToMany(targetEntity: Version::class, mappedBy: 'piece_id')]
    private Collection $versions;

    public function __construct()
    {
        $this->versions = new ArrayCollection();
    }

    public function getVersions(): Collection
    {
        return $this->versions;
    }
}

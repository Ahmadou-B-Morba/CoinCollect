<?php

namespace App\Entity;

use App\Repository\PaysRepository;
use Doctrine\ORM\Mapping as ORM;

#[ORM\Entity(repositoryClass: PaysRepository::class)]
class Pays
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\Column(length: 255)]
    private ?string $pays_nom = null;

    #[ORM\Column]
    private ?bool $pays_emmetteur = null;

    #[ORM\Column(length: 255)]
    private ?string $pays_iso = null;

    #[ORM\Column(length: 255)]
    private ?string $pays_etat = null;

    #[ORM\Column]
    private ?int $pays_adopt_euro = null;

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getPaysNom(): ?string
    {
        return $this->pays_nom;
    }

    public function setPaysNom(string $pays_nom): static
    {
        $this->pays_nom = $pays_nom;

        return $this;
    }

    public function isPaysEmmetteur(): ?bool
    {
        return $this->pays_emmetteur;
    }

    public function setPaysEmmetteur(bool $pays_emmetteur): static
    {
        $this->pays_emmetteur = $pays_emmetteur;

        return $this;
    }

    public function getPaysIso(): ?string
    {
        return $this->pays_iso;
    }

    public function setPaysIso(string $pays_iso): static
    {
        $this->pays_iso = $pays_iso;

        return $this;
    }

    public function getPaysEtat(): ?string
    {
        return $this->pays_etat;
    }

    public function setPaysEtat(string $pays_etat): static
    {
        $this->pays_etat = $pays_etat;

        return $this;
    }

    public function getPaysAdoptEuro(): ?int
    {
        return $this->pays_adopt_euro;
    }

    public function setPaysAdoptEuro(int $pays_adopt_euro): static
    {
        $this->pays_adopt_euro = $pays_adopt_euro;

        return $this;
    }
}

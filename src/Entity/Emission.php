<?php

namespace App\Entity;

use App\Repository\EmissionRepository;
use Doctrine\ORM\Mapping as ORM;

#[ORM\Entity(repositoryClass: EmissionRepository::class)]
class Emission
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\Column(length: 255)]
    private ?string $emiss_nom = null;

    #[ORM\Column(length: 255)]
    private ?string $emiss_annee = null;

    #[ORM\Column(length: 255)]
    private ?string $emiss_atelier = null;

    #[ORM\Column]
    private ?int $emiss_qtt = null;

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getEmissNom(): ?string
    {
        return $this->emiss_nom;
    }

    public function setEmissNom(string $emiss_nom): static
    {
        $this->emiss_nom = $emiss_nom;

        return $this;
    }

    public function getEmissAnnee(): ?string
    {
        return $this->emiss_annee;
    }

    public function setEmissAnnee(string $emiss_annee): static
    {
        $this->emiss_annee = $emiss_annee;

        return $this;
    }

    public function getEmissAtelier(): ?string
    {
        return $this->emiss_atelier;
    }

    public function setEmissAtelier(string $emiss_atelier): static
    {
        $this->emiss_atelier = $emiss_atelier;

        return $this;
    }

    public function getEmissQtt(): ?int
    {
        return $this->emiss_qtt;
    }

    public function setEmissQtt(int $emiss_qtt): static
    {
        $this->emiss_qtt = $emiss_qtt;

        return $this;
    }
}

<?php

namespace App\Entity;

use App\Repository\VersionRepository;
use Doctrine\Common\Collections\ArrayCollection;
use Doctrine\Common\Collections\Collection;
use Doctrine\ORM\Mapping as ORM;

#[ORM\Entity(repositoryClass: VersionRepository::class)]
class Version
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\Column(nullable: true)]
    private ?bool $vers_ed_lim = null;

    #[ORM\Column(length: 255)]
    private ?string $vers_descrip = null;

    #[ORM\Column(length: 255, nullable: true)]
    private ?string $vers_type = null;

    #[ORM\Column]
    private ?int $vers_diam_pc = null;

    #[ORM\Column(length: 255)]
    private ?string $vers_met_pc = null;

    #[ORM\Column(length: 255)]
    private ?string $vers_tranc_pc = null;

    #[ORM\Column]
    private ?float $vers_mass_pc = null;

    #[ORM\ManyToOne]
    #[ORM\JoinColumn(nullable: false)]
    private ?Piece $piece_id = null;

    #[ORM\ManyToOne]
    #[ORM\JoinColumn(nullable: false)]
    private ?Pays $pays_id = null;

    /**
     * @var Collection<int, Collections>
     */
    #[ORM\OneToMany(targetEntity: Collections::class, mappedBy: 'vers_id', orphanRemoval: true)]
    private Collection $collections;

    public function __construct()
    {
        $this->collections = new ArrayCollection();
    }

    public function getId(): ?int
    {
        return $this->id;
    }

    public function isVersEdLim(): ?bool
    {
        return $this->vers_ed_lim;
    }

    public function setVersEdLim(?bool $vers_ed_lim): static
    {
        $this->vers_ed_lim = $vers_ed_lim;

        return $this;
    }

    public function getVersDescrip(): ?string
    {
        return $this->vers_descrip;
    }

    public function setVersDescrip(string $vers_descrip): static
    {
        $this->vers_descrip = $vers_descrip;

        return $this;
    }

    public function getVersType(): ?string
    {
        return $this->vers_type;
    }

    public function setVersType(?string $vers_type): static
    {
        $this->vers_type = $vers_type;

        return $this;
    }

    public function getVersDiamPc(): ?int
    {
        return $this->vers_diam_pc;
    }

    public function setVersDiamPc(int $vers_diam_pc): static
    {
        $this->vers_diam_pc = $vers_diam_pc;

        return $this;
    }

    public function getVersMetPc(): ?string
    {
        return $this->vers_met_pc;
    }

    public function setVersMetPc(string $vers_met_pc): static
    {
        $this->vers_met_pc = $vers_met_pc;

        return $this;
    }

    public function getVersTrancPc(): ?string
    {
        return $this->vers_tranc_pc;
    }

    public function setVersTrancPc(string $vers_tranc_pc): static
    {
        $this->vers_tranc_pc = $vers_tranc_pc;

        return $this;
    }

    public function getVersMassPc(): ?float
    {
        return $this->vers_mass_pc;
    }

    public function setVersMassPc(float $vers_mass_pc): static
    {
        $this->vers_mass_pc = $vers_mass_pc;

        return $this;
    }

    public function getPieceId(): ?Piece
    {
        return $this->piece_id;
    }

    public function setPieceId(?Piece $piece_id): static
    {
        $this->piece_id = $piece_id;

        return $this;
    }

    public function getPaysId(): ?Pays
    {
        return $this->pays_id;
    }

    public function setPaysId(?Pays $pays_id): static
    {
        $this->pays_id = $pays_id;

        return $this;
    }

    /**
     * @return Collection<int, Collections>
     */
    public function getCollections(): Collection
    {
        return $this->collections;
    }

    public function addCollection(Collections $collection): static
    {
        if (!$this->collections->contains($collection)) {
            $this->collections->add($collection);
            $collection->setVersId($this);
        }

        return $this;
    }

    public function removeCollection(Collections $collection): static
    {
        if ($this->collections->removeElement($collection)) {
            // set the owning side to null (unless already changed)
            if ($collection->getVersId() === $this) {
                $collection->setVersId(null);
            }
        }

        return $this;
    }
}

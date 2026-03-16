<?php

namespace App\Entity;

use App\Repository\VersionEmissRepository;
use Doctrine\Common\Collections\ArrayCollection;
use Doctrine\Common\Collections\Collection;
use Doctrine\ORM\Mapping as ORM;

#[ORM\Entity(repositoryClass: VersionEmissRepository::class)]
class VersionEmiss
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    /**
     * @var Collection<int, Version>
     */
    #[ORM\ManyToMany(targetEntity: Version::class)]
    private Collection $vers_id;

    #[ORM\ManyToOne]
    #[ORM\JoinColumn(nullable: false)]
    private ?Emission $emiss_id = null;

    public function __construct()
    {
        $this->vers_id = new ArrayCollection();
    }

    public function getId(): ?int
    {
        return $this->id;
    }

    /**
     * @return Collection<int, Version>
     */
    public function getVersId(): Collection
    {
        return $this->vers_id;
    }

    public function addVersId(Version $versId): static
    {
        if (!$this->vers_id->contains($versId)) {
            $this->vers_id->add($versId);
        }

        return $this;
    }

    public function removeVersId(Version $versId): static
    {
        $this->vers_id->removeElement($versId);

        return $this;
    }

    public function getEmissId(): ?Emission
    {
        return $this->emiss_id;
    }

    public function setEmissId(?Emission $emiss_id): static
    {
        $this->emiss_id = $emiss_id;

        return $this;
    }
}

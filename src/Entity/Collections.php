<?php

namespace App\Entity;

use App\Repository\CollectionsRepository;
use Doctrine\ORM\Mapping as ORM;

#[ORM\Entity(repositoryClass: CollectionsRepository::class)]
class Collections
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\Column]
    private ?int $collection_qtt = null;

    #[ORM\ManyToOne(inversedBy: 'collections')]
    #[ORM\JoinColumn(nullable: false)]
    private ?Collectionneur $collect_id = null;

    #[ORM\ManyToOne(inversedBy: 'collections')]
    #[ORM\JoinColumn(nullable: false)]
    private ?Version $vers_id = null;

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getCollectionQtt(): ?int
    {
        return $this->collection_qtt;
    }

    public function setCollectionQtt(int $collection_qtt): static
    {
        $this->collection_qtt = $collection_qtt;

        return $this;
    }

    public function getCollectId(): ?Collectionneur
    {
        return $this->collect_id;
    }

    public function setCollectId(?Collectionneur $collect_id): static
    {
        $this->collect_id = $collect_id;

        return $this;
    }

    public function getVersId(): ?Version
    {
        return $this->vers_id;
    }

    public function setVersId(?Version $vers_id): static
    {
        $this->vers_id = $vers_id;

        return $this;
    }
}

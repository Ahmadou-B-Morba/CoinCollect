<?php

namespace App\Form;

use App\Entity\Collectionneur;
use App\Entity\Collections;
use App\Entity\Version;
use Symfony\Bridge\Doctrine\Form\Type\EntityType;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;

class CollectionsType extends AbstractType
{
    public function buildForm(FormBuilderInterface $builder, array $options): void
    {
        $builder
            ->add('collection_qtt')
            ->add('collect_id', EntityType::class, [
                'class' => Collectionneur::class,
                'choice_label' => 'id',
            ])
            ->add('vers_id', EntityType::class, [
                'class' => Version::class,
                'choice_label' => 'id',
            ])
        ;
    }

    public function configureOptions(OptionsResolver $resolver): void
    {
        $resolver->setDefaults([
            'data_class' => Collections::class,
        ]);
    }
}

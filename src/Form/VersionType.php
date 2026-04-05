<?php

namespace App\Form;

use App\Entity\Pays;
use App\Entity\Piece;
use App\Entity\Version;
use Symfony\Bridge\Doctrine\Form\Type\EntityType;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;

class VersionType extends AbstractType
{
    public function buildForm(FormBuilderInterface $builder, array $options): void
    {
        $builder
            ->add('vers_ed_lim')
            ->add('vers_descrip')
            ->add('vers_type')
            ->add('vers_diam_pc')
            ->add('vers_met_pc')
            ->add('vers_tranc_pc')
            ->add('vers_mass_pc')
            ->add('piece_id', EntityType::class, [
                'class' => Piece::class,
                'choice_label' => 'id',
            ])
            ->add('pays_id', EntityType::class, [
                'class' => Pays::class,
                'choice_label' => 'pays_nom',
            ])
        ;
    }

    public function configureOptions(OptionsResolver $resolver): void
    {
        $resolver->setDefaults([
            'data_class' => Version::class,
        ]);
    }
}

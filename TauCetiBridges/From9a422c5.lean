import Batteries.Classes.RatCast
import Batteries.Logic
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Algebra.Defs
import Mathlib.Algebra.Algebra.Equiv
import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.Algebra.NonUnitalHom
import Mathlib.Algebra.Algebra.Opposite
import Mathlib.Algebra.Algebra.Pi
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.Algebra.Algebra.Subalgebra.Lattice
import Mathlib.Algebra.Algebra.Subalgebra.Operations
import Mathlib.Algebra.Algebra.Tower
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Defs
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Category.CommAlgCat.Basic
import Mathlib.Algebra.Category.FGModuleCat.Abelian
import Mathlib.Algebra.Category.FGModuleCat.Basic
import Mathlib.Algebra.Category.FGModuleCat.Colimits
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.FGModuleCat.Limits
import Mathlib.Algebra.Category.Grp.Abelian
import Mathlib.Algebra.Category.Grp.Adjunctions
import Mathlib.Algebra.Category.Grp.Basic
import Mathlib.Algebra.Category.Grp.Biproducts
import Mathlib.Algebra.Category.Grp.Colimits
import Mathlib.Algebra.Category.Grp.EpiMono
import Mathlib.Algebra.Category.Grp.ForgetCorepresentable
import Mathlib.Algebra.Category.Grp.Kernels
import Mathlib.Algebra.Category.Grp.Preadditive
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Category.ModuleCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Colimits
import Mathlib.Algebra.Category.ModuleCat.EpiMono
import Mathlib.Algebra.Category.ModuleCat.Kernels
import Mathlib.Algebra.Category.ModuleCat.Limits
import Mathlib.Algebra.Category.ModuleCat.Presheaf
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Presheaf.ChangeOfRings
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Sheafification
import Mathlib.Algebra.Category.ModuleCat.Sheaf
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Free
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Generators
import Mathlib.Algebra.Category.ModuleCat.Stalk
import Mathlib.Algebra.Category.ModuleCat.Ulift
import Mathlib.Algebra.Category.Ring.Basic
import Mathlib.Algebra.Category.Ring.Colimits
import Mathlib.Algebra.Category.Ring.Under.Basic
import Mathlib.Algebra.CharP.Defs
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.DirectSum.Basic
import Mathlib.Algebra.DirectSum.Decomposition
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.DirectSum.Ring
import Mathlib.Algebra.Divisibility.Basic
import Mathlib.Algebra.Divisibility.Units
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.EuclideanDomain.Defs
import Mathlib.Algebra.EuclideanDomain.Field
import Mathlib.Algebra.EuclideanDomain.Int
import Mathlib.Algebra.Exact.Basic
import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.Field.Defs
import Mathlib.Algebra.Field.IsField
import Mathlib.Algebra.Field.Rat
import Mathlib.Algebra.Field.Subfield.Defs
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.FreeAbelianGroup.Finsupp
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.Group.Action.Basic
import Mathlib.Algebra.Group.Action.Defs
import Mathlib.Algebra.Group.Action.End
import Mathlib.Algebra.Group.Action.Faithful
import Mathlib.Algebra.Group.Action.Hom
import Mathlib.Algebra.Group.Action.Opposite
import Mathlib.Algebra.Group.Action.Pi
import Mathlib.Algebra.Group.Action.Pointwise.Set.Basic
import Mathlib.Algebra.Group.Action.Pretransitive
import Mathlib.Algebra.Group.Action.Units
import Mathlib.Algebra.Group.AddChar
import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Group.Commutator
import Mathlib.Algebra.Group.Commute.Defs
import Mathlib.Algebra.Group.Defs
import Mathlib.Algebra.Group.DivInvMonoid
import Mathlib.Algebra.Group.End
import Mathlib.Algebra.Group.Equiv.Basic
import Mathlib.Algebra.Group.Equiv.Defs
import Mathlib.Algebra.Group.Equiv.Opposite
import Mathlib.Algebra.Group.Equiv.TypeTags
import Mathlib.Algebra.Group.Even
import Mathlib.Algebra.Group.Finsupp
import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Algebra.Group.Hom.CompTypeclasses
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.Group.Hom.End
import Mathlib.Algebra.Group.Hom.Instances
import Mathlib.Algebra.Group.InjSurj
import Mathlib.Algebra.Group.Int.Defs
import Mathlib.Algebra.Group.Irreducible.Defs
import Mathlib.Algebra.Group.IsApply
import Mathlib.Algebra.Group.IsCommutative
import Mathlib.Algebra.Group.Monoid
import Mathlib.Algebra.Group.Nat.Defs
import Mathlib.Algebra.Group.Nat.Even
import Mathlib.Algebra.Group.Opposite
import Mathlib.Algebra.Group.Pi.Basic
import Mathlib.Algebra.Group.Pi.Units
import Mathlib.Algebra.Group.Pointwise.Set.Finite
import Mathlib.Algebra.Group.Pointwise.Set.Scalar
import Mathlib.Algebra.Group.PowIterate
import Mathlib.Algebra.Group.Prod
import Mathlib.Algebra.Group.Semigroup
import Mathlib.Algebra.Group.Subgroup.Actions
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.Group.Subgroup.Defs
import Mathlib.Algebra.Group.Subgroup.Ker
import Mathlib.Algebra.Group.Subgroup.Lattice
import Mathlib.Algebra.Group.Subgroup.Map
import Mathlib.Algebra.Group.Subgroup.MulOpposite
import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
import Mathlib.Algebra.Group.Submonoid.BigOperators
import Mathlib.Algebra.Group.Submonoid.Defs
import Mathlib.Algebra.Group.Submonoid.DistribMulAction
import Mathlib.Algebra.Group.Submonoid.Membership
import Mathlib.Algebra.Group.Submonoid.MulAction
import Mathlib.Algebra.Group.Submonoid.Operations
import Mathlib.Algebra.Group.Subsemigroup.Defs
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.Algebra.Group.TypeTags.Hom
import Mathlib.Algebra.Group.ULift
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Algebra.Group.Units.Hom
import Mathlib.Algebra.Group.Units.Opposite
import Mathlib.Algebra.GroupWithZero.Action.Basic
import Mathlib.Algebra.GroupWithZero.Action.Defs
import Mathlib.Algebra.GroupWithZero.Action.End
import Mathlib.Algebra.GroupWithZero.Action.Opposite
import Mathlib.Algebra.GroupWithZero.Action.Units
import Mathlib.Algebra.GroupWithZero.Associated
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.GroupWithZero.Defs
import Mathlib.Algebra.GroupWithZero.Hom
import Mathlib.Algebra.GroupWithZero.InjSurj
import Mathlib.Algebra.GroupWithZero.Nat
import Mathlib.Algebra.GroupWithZero.NeZero
import Mathlib.Algebra.GroupWithZero.Opposite
import Mathlib.Algebra.GroupWithZero.ULift
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.GroupWithZero.Units.Lemmas
import Mathlib.Algebra.Homology.Additive
import Mathlib.Algebra.Homology.AlternatingConst
import Mathlib.Algebra.Homology.ComplexShape
import Mathlib.Algebra.Homology.ConcreteCategory
import Mathlib.Algebra.Homology.DerivedCategory.Basic
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Basic
import Mathlib.Algebra.Homology.DerivedCategory.Ext.EnoughProjectives
import Mathlib.Algebra.Homology.DerivedCategory.Ext.ExtClass
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.DerivedCategory.Ext.TStructure
import Mathlib.Algebra.Homology.DerivedCategory.KInjective
import Mathlib.Algebra.Homology.DerivedCategory.KProjective
import Mathlib.Algebra.Homology.DerivedCategory.Linear
import Mathlib.Algebra.Homology.DerivedCategory.SmallShiftedHom
import Mathlib.Algebra.Homology.Embedding.Basic
import Mathlib.Algebra.Homology.Embedding.Boundary
import Mathlib.Algebra.Homology.Embedding.CochainComplex
import Mathlib.Algebra.Homology.Embedding.Extend
import Mathlib.Algebra.Homology.Embedding.ExtendHomology
import Mathlib.Algebra.Homology.Embedding.IsSupported
import Mathlib.Algebra.Homology.Embedding.TruncGE
import Mathlib.Algebra.Homology.Embedding.TruncLE
import Mathlib.Algebra.Homology.ExactSequence
import Mathlib.Algebra.Homology.ExactSequenceFour
import Mathlib.Algebra.Homology.HomologicalComplex
import Mathlib.Algebra.Homology.Homotopy
import Mathlib.Algebra.Homology.HomotopyCategory
import Mathlib.Algebra.Homology.HomotopyCategory.HomComplex
import Mathlib.Algebra.Homology.HomotopyCategory.HomComplexCohomology
import Mathlib.Algebra.Homology.HomotopyCategory.HomComplexShift
import Mathlib.Algebra.Homology.HomotopyCategory.HomComplexSingle
import Mathlib.Algebra.Homology.HomotopyCategory.KInjective
import Mathlib.Algebra.Homology.HomotopyCategory.KProjective
import Mathlib.Algebra.Homology.HomotopyCategory.Shift
import Mathlib.Algebra.Homology.HomotopyCategory.ShiftSequence
import Mathlib.Algebra.Homology.HomotopyCategory.SingleFunctors
import Mathlib.Algebra.Homology.Linear
import Mathlib.Algebra.Homology.LinearYonedaObj
import Mathlib.Algebra.Homology.LocalCohomology
import Mathlib.Algebra.Homology.Opposite
import Mathlib.Algebra.Homology.QuasiIso
import Mathlib.Algebra.Homology.ShortComplex.Ab
import Mathlib.Algebra.Homology.ShortComplex.Abelian
import Mathlib.Algebra.Homology.ShortComplex.Basic
import Mathlib.Algebra.Homology.ShortComplex.ConcreteCategory
import Mathlib.Algebra.Homology.ShortComplex.Exact
import Mathlib.Algebra.Homology.ShortComplex.HomologicalComplex
import Mathlib.Algebra.Homology.ShortComplex.Homology
import Mathlib.Algebra.Homology.ShortComplex.LeftHomology
import Mathlib.Algebra.Homology.ShortComplex.Limits
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Homology.ShortComplex.PreservesHomology
import Mathlib.Algebra.Homology.ShortComplex.RightHomology
import Mathlib.Algebra.Homology.ShortComplex.ShortExact
import Mathlib.Algebra.Homology.ShortComplex.SnakeLemma
import Mathlib.Algebra.Homology.SpectralObject.Basic
import Mathlib.Algebra.Homology.SpectralObject.Cycles
import Mathlib.Algebra.Homology.SpectralObject.Differentials
import Mathlib.Algebra.Homology.SpectralObject.EpiMono
import Mathlib.Algebra.Homology.SpectralObject.FirstPage
import Mathlib.Algebra.Homology.SpectralObject.HasSpectralSequence
import Mathlib.Algebra.Homology.SpectralObject.Homology
import Mathlib.Algebra.Homology.SpectralObject.Page
import Mathlib.Algebra.Homology.SpectralObject.SpectralSequence
import Mathlib.Algebra.Homology.SpectralSequence.Basic
import Mathlib.Algebra.Homology.Square
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Ideal
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Lie.Quotient
import Mathlib.Algebra.Lie.SerreConstruction
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.CharacterModule
import Mathlib.Algebra.Module.Defs
import Mathlib.Algebra.Module.End
import Mathlib.Algebra.Module.Equiv.Basic
import Mathlib.Algebra.Module.Equiv.Defs
import Mathlib.Algebra.Module.Equiv.Opposite
import Mathlib.Algebra.Module.Hom
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.LocalizedModule.Basic
import Mathlib.Algebra.Module.LocalizedModule.Submodule
import Mathlib.Algebra.Module.NatInt
import Mathlib.Algebra.Module.Opposite
import Mathlib.Algebra.Module.Pi
import Mathlib.Algebra.Module.Presentation.Basic
import Mathlib.Algebra.Module.Projective
import Mathlib.Algebra.Module.RingHom
import Mathlib.Algebra.Module.Submodule.Basic
import Mathlib.Algebra.Module.Submodule.Defs
import Mathlib.Algebra.Module.Submodule.Equiv
import Mathlib.Algebra.Module.Submodule.Ker
import Mathlib.Algebra.Module.Submodule.Lattice
import Mathlib.Algebra.Module.Submodule.LinearMap
import Mathlib.Algebra.Module.Submodule.Map
import Mathlib.Algebra.Module.Submodule.Range
import Mathlib.Algebra.Module.Submodule.RestrictScalars
import Mathlib.Algebra.Module.Torsion.Basic
import Mathlib.Algebra.Module.Torsion.Free
import Mathlib.Algebra.Module.ULift
import Mathlib.Algebra.Module.ZMod
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.MonoidAlgebra.Defs
import Mathlib.Algebra.MonoidAlgebra.Module
import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Algebra.NeZero
import Mathlib.Algebra.NoZeroSMulDivisors.Basic
import Mathlib.Algebra.NoZeroSMulDivisors.Defs
import Mathlib.Algebra.Notation.Bracket
import Mathlib.Algebra.Notation.Defs
import Mathlib.Algebra.Notation.Pi.Basic
import Mathlib.Algebra.Notation.Pi.Defs
import Mathlib.Algebra.Notation.Prod
import Mathlib.Algebra.Opposites
import Mathlib.Algebra.Order.AbsoluteValue.Basic
import Mathlib.Algebra.Order.Antidiag.Prod
import Mathlib.Algebra.Order.Archimedean.Defs
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.CauSeq.Basic
import Mathlib.Algebra.Order.CauSeq.BigOperators
import Mathlib.Algebra.Order.CauSeq.Completion
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.Floor.Defs
import Mathlib.Algebra.Order.Group.Abs
import Mathlib.Algebra.Order.Group.Nat
import Mathlib.Algebra.Order.Group.Unbundled.Abs
import Mathlib.Algebra.Order.Group.Unbundled.Basic
import Mathlib.Algebra.Order.GroupWithZero.Basic
import Mathlib.Algebra.Order.GroupWithZero.Canonical
import Mathlib.Algebra.Order.GroupWithZero.Defs
import Mathlib.Algebra.Order.Hom.Monoid
import Mathlib.Algebra.Order.Hom.MonoidWithZero
import Mathlib.Algebra.Order.IsBotOne
import Mathlib.Algebra.Order.Monoid.Canonical.Defs
import Mathlib.Algebra.Order.Monoid.Defs
import Mathlib.Algebra.Order.Monoid.Unbundled.Basic
import Mathlib.Algebra.Order.Monoid.Unbundled.Defs
import Mathlib.Algebra.Order.Monoid.Unbundled.ExistsOfLE
import Mathlib.Algebra.Order.Monoid.Unbundled.WithTop
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Ring.Nat
import Mathlib.Algebra.Order.Ring.Unbundled.Basic
import Mathlib.Algebra.Order.Sub.Defs
import Mathlib.Algebra.Order.ToIntervalMod
import Mathlib.Algebra.Order.ZeroLEOne
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.Polynomial.Degree.Defs
import Mathlib.Algebra.Polynomial.Degree.Domain
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Inductions
import Mathlib.Algebra.Polynomial.Module.AEval
import Mathlib.Algebra.Polynomial.Module.Basic
import Mathlib.Algebra.Polynomial.Monomial
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Quotient
import Mathlib.Algebra.Ring.Action.Basic
import Mathlib.Algebra.Ring.Action.End
import Mathlib.Algebra.Ring.Action.Rat
import Mathlib.Algebra.Ring.Action.Subobjects
import Mathlib.Algebra.Ring.AddAut
import Mathlib.Algebra.Ring.Aut
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Ring.CharZero
import Mathlib.Algebra.Ring.CompTypeclasses
import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Ring.Divisibility.Basic
import Mathlib.Algebra.Ring.Equiv
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Algebra.Ring.InjSurj
import Mathlib.Algebra.Ring.Int.Defs
import Mathlib.Algebra.Ring.Nat
import Mathlib.Algebra.Ring.NegOnePow
import Mathlib.Algebra.Ring.Opposite
import Mathlib.Algebra.Ring.Parity
import Mathlib.Algebra.Ring.Periodic
import Mathlib.Algebra.Ring.Pi
import Mathlib.Algebra.Ring.Prod
import Mathlib.Algebra.Ring.Rat
import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.Algebra.Ring.Subring.Defs
import Mathlib.Algebra.Ring.Subsemiring.Defs
import Mathlib.Algebra.Ring.TransferInstance
import Mathlib.Algebra.Ring.ULift
import Mathlib.Algebra.Ring.Units
import Mathlib.Algebra.Star.Basic
import Mathlib.Algebra.Torsor.Defs
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.Algebra.TrivSqZeroExt.Ideal
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.StructureSheaf
import Mathlib.AlgebraicTopology.AlternatingFaceMapComplex
import Mathlib.AlgebraicTopology.SimplexCategory.Basic
import Mathlib.AlgebraicTopology.SimplexCategory.Defs
import Mathlib.AlgebraicTopology.SimplexCategory.Truncated
import Mathlib.AlgebraicTopology.SimplicialObject.Basic
import Mathlib.AlgebraicTopology.SimplicialObject.Coskeletal
import Mathlib.AlgebraicTopology.SimplicialSet.AnodyneExtensions.Op
import Mathlib.AlgebraicTopology.SimplicialSet.AnodyneExtensions.Pairing
import Mathlib.AlgebraicTopology.SimplicialSet.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.CoherentIso
import Mathlib.AlgebraicTopology.SimplicialSet.CompStruct
import Mathlib.AlgebraicTopology.SimplicialSet.CompStructTruncated
import Mathlib.AlgebraicTopology.SimplicialSet.Coskeletal
import Mathlib.AlgebraicTopology.SimplicialSet.Homology.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.Homology.MapHomologicalComplex
import Mathlib.AlgebraicTopology.SimplicialSet.Homology.Relative
import Mathlib.AlgebraicTopology.SimplicialSet.HomotopyCat
import Mathlib.AlgebraicTopology.SimplicialSet.Nerve
import Mathlib.AlgebraicTopology.SimplicialSet.NerveAdjunction
import Mathlib.AlgebraicTopology.SimplicialSet.NerveCodiscrete
import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplices
import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplicesSubcomplex
import Mathlib.AlgebraicTopology.SimplicialSet.Op
import Mathlib.AlgebraicTopology.SimplicialSet.Path
import Mathlib.AlgebraicTopology.SimplicialSet.ProdStdSimplex
import Mathlib.AlgebraicTopology.SimplicialSet.SSetPair
import Mathlib.AlgebraicTopology.SimplicialSet.Simplices
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.AlgebraicTopology.SimplicialSet.StrictSegal
import Mathlib.AlgebraicTopology.SimplicialSet.Subcomplex
import Mathlib.AlgebraicTopology.SimplicialSet.SubcomplexOp
import Mathlib.AlgebraicTopology.SimplicialSet.Subdivision
import Mathlib.Analysis.BoxIntegral.Partition.Filter
import Mathlib.Analysis.CStarAlgebra.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Defs
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Complex.Norm
import Mathlib.Analysis.Complex.Poisson
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.FunctionsBoundedAtInfty
import Mathlib.Analysis.Complex.UpperHalfPlane.Measure
import Mathlib.Analysis.Complex.UpperHalfPlane.MoebiusAction
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.Convex.Intrinsic
import Mathlib.Analysis.Fourier.FiniteAbelian.PontryaginDuality
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.InnerProductSpace.Defs
import Mathlib.Analysis.InnerProductSpace.GramSchmidtOrtho
import Mathlib.Analysis.InnerProductSpace.LinearMap
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.InnerProductSpace.Projection.Basic
import Mathlib.Analysis.InnerProductSpace.Subspace
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Matrix.LDL
import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.Matrix.PosDef
import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Field.WithAbs
import Mathlib.Analysis.Normed.Group.AddTorsor
import Mathlib.Analysis.Normed.Group.BallSphere
import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Analysis.Normed.Group.Defs
import Mathlib.Analysis.Normed.Group.Real
import Mathlib.Analysis.Normed.Group.Seminorm
import Mathlib.Analysis.Normed.Group.Submodule
import Mathlib.Analysis.Normed.Lp.WithLp
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Analysis.Normed.MulAction
import Mathlib.Analysis.Normed.Operator.ContinuousLinearMap
import Mathlib.Analysis.Normed.Operator.Extend
import Mathlib.Analysis.Normed.Operator.LinearIsometry
import Mathlib.Analysis.Normed.Ring.Basic
import Mathlib.Analysis.Normed.Ring.Finite
import Mathlib.Analysis.Normed.Ring.WithAbs
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.RCLike.Basic
import Mathlib.Analysis.RCLike.Lemmas
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.ArithmeticGeometricMean
import Mathlib.Analysis.SpecialFunctions.Complex.CircleMap
import Mathlib.Analysis.SpecialFunctions.Log.ERealExp
import Mathlib.Analysis.SpecialFunctions.MulExpNegMulSq
import Mathlib.Analysis.SpecialFunctions.Sigmoid
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.Analysis.SpecialFunctions.Stirling
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Sinc
import Mathlib.Basic.Complex.Basic
import Mathlib.Basic.Complex.BigOperators
import Mathlib.Basic.ENNReal.Basic
import Mathlib.Basic.ExistsUnique
import Mathlib.Basic.Finite.Defs
import Mathlib.Basic.FunLike.Basic
import Mathlib.Basic.FunLike.Embedding
import Mathlib.Basic.FunLike.Equiv
import Mathlib.Basic.IsEmpty.Defs
import Mathlib.Basic.Logic.Basic
import Mathlib.Basic.NNReal.Defs
import Mathlib.Basic.Nonempty
import Mathlib.Basic.Nontrivial.Defs
import Mathlib.Basic.Opposite
import Mathlib.Basic.Real.Basic
import Mathlib.Basic.Rel
import Mathlib.Basic.SProd
import Mathlib.Basic.SetLike.Basic
import Mathlib.Basic.Sign.Basic
import Mathlib.Basic.Sign.Defs
import Mathlib.Basic.Unique
import Mathlib.Basic.UnivLE
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Abelian.DiagramLemmas.KernelCokernelComp
import Mathlib.CategoryTheory.Abelian.Exact
import Mathlib.CategoryTheory.Abelian.FunctorCategory
import Mathlib.CategoryTheory.Abelian.Images
import Mathlib.CategoryTheory.Abelian.Injective.Ext
import Mathlib.CategoryTheory.Abelian.Injective.Extend
import Mathlib.CategoryTheory.Abelian.Injective.Resolution
import Mathlib.CategoryTheory.Abelian.LeftDerived
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Abelian.Projective.Ext
import Mathlib.CategoryTheory.Abelian.Projective.Extend
import Mathlib.CategoryTheory.Abelian.Projective.Resolution
import Mathlib.CategoryTheory.Abelian.Refinements
import Mathlib.CategoryTheory.Abelian.Transfer
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Action.Limits
import Mathlib.CategoryTheory.Adjunction.Additive
import Mathlib.CategoryTheory.Adjunction.Basic
import Mathlib.CategoryTheory.Adjunction.FullyFaithful
import Mathlib.CategoryTheory.Adjunction.Limits
import Mathlib.CategoryTheory.Balanced
import Mathlib.CategoryTheory.Bicategory.Basic
import Mathlib.CategoryTheory.Category.Basic
import Mathlib.CategoryTheory.Category.Cat
import Mathlib.CategoryTheory.Category.Preorder
import Mathlib.CategoryTheory.Category.ReflQuiv
import Mathlib.CategoryTheory.CodiscreteCategory
import Mathlib.CategoryTheory.CommSq
import Mathlib.CategoryTheory.Comma.Arrow
import Mathlib.CategoryTheory.Comma.Basic
import Mathlib.CategoryTheory.Comma.Over.Basic
import Mathlib.CategoryTheory.Comma.Over.Pullback
import Mathlib.CategoryTheory.Comma.StructuredArrow.Basic
import Mathlib.CategoryTheory.ComposableArrows.Basic
import Mathlib.CategoryTheory.ComposableArrows.Four
import Mathlib.CategoryTheory.ComposableArrows.Three
import Mathlib.CategoryTheory.ComposableArrows.Two
import Mathlib.CategoryTheory.ConcreteCategory.Basic
import Mathlib.CategoryTheory.ConcreteCategory.Bundled
import Mathlib.CategoryTheory.ConcreteCategory.Forget
import Mathlib.CategoryTheory.Discrete.Basic
import Mathlib.CategoryTheory.EffectiveEpi.Basic
import Mathlib.CategoryTheory.Elementwise
import Mathlib.CategoryTheory.Endomorphism
import Mathlib.CategoryTheory.EpiMono
import Mathlib.CategoryTheory.EqToHom
import Mathlib.CategoryTheory.Equivalence
import Mathlib.CategoryTheory.EssentiallySmall
import Mathlib.CategoryTheory.Functor.Basic
import Mathlib.CategoryTheory.Functor.Category
import Mathlib.CategoryTheory.Functor.Const
import Mathlib.CategoryTheory.Functor.EpiMono
import Mathlib.CategoryTheory.Functor.FullyFaithful
import Mathlib.CategoryTheory.Functor.KanExtension.Basic
import Mathlib.CategoryTheory.Functor.KanExtension.Pointwise
import Mathlib.CategoryTheory.Functor.KanExtension.RestrictedYoneda
import Mathlib.CategoryTheory.HomCongr
import Mathlib.CategoryTheory.InducedCategory
import Mathlib.CategoryTheory.Iso
import Mathlib.CategoryTheory.Limits.Cones
import Mathlib.CategoryTheory.Limits.Creates
import Mathlib.CategoryTheory.Limits.Final
import Mathlib.CategoryTheory.Limits.FunctorCategory.Basic
import Mathlib.CategoryTheory.Limits.HasLimits
import Mathlib.CategoryTheory.Limits.IsLimit
import Mathlib.CategoryTheory.Limits.Preserves.Basic
import Mathlib.CategoryTheory.Limits.Preserves.Finite
import Mathlib.CategoryTheory.Limits.Preserves.Shapes.AbelianImages
import Mathlib.CategoryTheory.Limits.Preserves.Shapes.Equalizers
import Mathlib.CategoryTheory.Limits.Preserves.Shapes.Kernels
import Mathlib.CategoryTheory.Limits.Preserves.Shapes.Products
import Mathlib.CategoryTheory.Limits.Preserves.Shapes.Zero
import Mathlib.CategoryTheory.Limits.Preserves.SigmaConst
import Mathlib.CategoryTheory.Limits.Shapes.BinaryBiproducts
import Mathlib.CategoryTheory.Limits.Shapes.BinaryProducts.WalkingPair
import Mathlib.CategoryTheory.Limits.Shapes.Biproducts
import Mathlib.CategoryTheory.Limits.Shapes.Equalizers
import Mathlib.CategoryTheory.Limits.Shapes.FiniteLimits
import Mathlib.CategoryTheory.Limits.Shapes.FiniteProducts
import Mathlib.CategoryTheory.Limits.Shapes.Images
import Mathlib.CategoryTheory.Limits.Shapes.IsTerminal
import Mathlib.CategoryTheory.Limits.Shapes.Kernels
import Mathlib.CategoryTheory.Limits.Shapes.NormalMono.Basic
import Mathlib.CategoryTheory.Limits.Shapes.NormalMono.Equalizers
import Mathlib.CategoryTheory.Limits.Shapes.Opposites.Kernels
import Mathlib.CategoryTheory.Limits.Shapes.Products
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.Cospan
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.HasPullback
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.PullbackCone
import Mathlib.CategoryTheory.Limits.Shapes.RegularMono
import Mathlib.CategoryTheory.Limits.Shapes.StrongEpi
import Mathlib.CategoryTheory.Limits.Shapes.Terminal
import Mathlib.CategoryTheory.Limits.Shapes.WidePullbacks
import Mathlib.CategoryTheory.Limits.Shapes.ZeroMorphisms
import Mathlib.CategoryTheory.Limits.Shapes.ZeroObjects
import Mathlib.CategoryTheory.Limits.Types.Colimits
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Linear.Yoneda
import Mathlib.CategoryTheory.Localization.Predicate
import Mathlib.CategoryTheory.Localization.SmallShiftedHom
import Mathlib.CategoryTheory.Monoidal.Bimod
import Mathlib.CategoryTheory.Monoidal.Cartesian.Basic
import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Monoidal.FunctorCategory
import Mathlib.CategoryTheory.Monoidal.Mon
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.CategoryTheory.MorphismProperty.Basic
import Mathlib.CategoryTheory.MorphismProperty.Comma
import Mathlib.CategoryTheory.MorphismProperty.Composition
import Mathlib.CategoryTheory.NatIso
import Mathlib.CategoryTheory.NatTrans
import Mathlib.CategoryTheory.ObjectProperty.Basic
import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory
import Mathlib.CategoryTheory.Opposites
import Mathlib.CategoryTheory.PUnit
import Mathlib.CategoryTheory.PathCategory.Basic
import Mathlib.CategoryTheory.Preadditive.AdditiveFunctor
import Mathlib.CategoryTheory.Preadditive.Basic
import Mathlib.CategoryTheory.Preadditive.Biproducts
import Mathlib.CategoryTheory.Preadditive.FunctorCategory
import Mathlib.CategoryTheory.Preadditive.Injective.Resolution
import Mathlib.CategoryTheory.Preadditive.Projective.Resolution
import Mathlib.CategoryTheory.Products.Basic
import Mathlib.CategoryTheory.Quotient
import Mathlib.CategoryTheory.Shift.Basic
import Mathlib.CategoryTheory.Shift.CommShift
import Mathlib.CategoryTheory.Shift.ShiftedHom
import Mathlib.CategoryTheory.SingleObj
import Mathlib.CategoryTheory.Sites.Abelian
import Mathlib.CategoryTheory.Sites.ConstantSheaf
import Mathlib.CategoryTheory.Sites.DenseSubsite.Basic
import Mathlib.CategoryTheory.Sites.Grothendieck
import Mathlib.CategoryTheory.Sites.LocallyBijective
import Mathlib.CategoryTheory.Sites.LocallySurjective
import Mathlib.CategoryTheory.Sites.MayerVietorisSquare
import Mathlib.CategoryTheory.Sites.Sheaf
import Mathlib.CategoryTheory.Sites.SheafCohomology.Basic
import Mathlib.CategoryTheory.Sites.SheafCohomology.ExactSequences
import Mathlib.CategoryTheory.Sites.SheafCohomology.MayerVietoris
import Mathlib.CategoryTheory.Sites.Sheafification
import Mathlib.CategoryTheory.Sites.Spaces
import Mathlib.CategoryTheory.Square
import Mathlib.CategoryTheory.Subfunctor.Basic
import Mathlib.CategoryTheory.Types.Basic
import Mathlib.CategoryTheory.Whiskering
import Mathlib.CategoryTheory.Yoneda
import Mathlib.Combinatorics.Enumerative.Bell
import Mathlib.Combinatorics.Quiver.Basic
import Mathlib.Combinatorics.Quiver.Prefunctor
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Data.DFinsupp.Defs
import Mathlib.Data.EReal.Basic
import Mathlib.Data.Fin.SuccPred
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Finset.BooleanAlgebra
import Mathlib.Data.Finset.Defs
import Mathlib.Data.Finset.Empty
import Mathlib.Data.Finset.Filter
import Mathlib.Data.Finset.Image
import Mathlib.Data.Finset.Insert
import Mathlib.Data.Finset.Lattice.Basic
import Mathlib.Data.Finset.NatAntidiagonal
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Range
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Finsupp.Basic
import Mathlib.Data.Finsupp.Defs
import Mathlib.Data.Finsupp.Ext
import Mathlib.Data.Finsupp.SMul
import Mathlib.Data.Finsupp.SMulWithZero
import Mathlib.Data.Finsupp.Single
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Defs
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.OfMap
import Mathlib.Data.Int.Cast.Basic
import Mathlib.Data.Int.Cast.Defs
import Mathlib.Data.Int.Cast.Lemmas
import Mathlib.Data.Int.Order.Basic
import Mathlib.Data.Int.Order.Units
import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Matrix.Diagonal
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.NNRat.Defs
import Mathlib.Data.Nat.Basic
import Mathlib.Data.Nat.Cast.Basic
import Mathlib.Data.Nat.Cast.Defs
import Mathlib.Data.Nat.Cast.Order.Basic
import Mathlib.Data.Nat.Cast.Order.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Nat.Init
import Mathlib.Data.Nat.Nth
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Prod.Basic
import Mathlib.Data.Quot
import Mathlib.Data.Rat.Cast.CharZero
import Mathlib.Data.Rat.Defs
import Mathlib.Data.Rat.Init
import Mathlib.Data.Set.Basic
import Mathlib.Data.Set.CoeSort
import Mathlib.Data.Set.Defs
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Data.Set.Finite.Range
import Mathlib.Data.Set.Function
import Mathlib.Data.Set.Image
import Mathlib.Data.Set.Inclusion
import Mathlib.Data.Set.Insert
import Mathlib.Data.Set.Lattice.Bounded
import Mathlib.Data.Set.Lattice.Indexed
import Mathlib.Data.Set.Operations
import Mathlib.Data.Set.PowersetCard
import Mathlib.Data.Set.Restrict
import Mathlib.Data.Subtype
import Mathlib.Data.ZMod.Aut
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.ZMod.Defs
import Mathlib.Data.ZMod.QuotientGroup
import Mathlib.Data.ZMod.QuotientRing
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.Finite.GaloisField
import Mathlib.FieldTheory.Galois.Abelian
import Mathlib.FieldTheory.Galois.Basic
import Mathlib.FieldTheory.Galois.Infinite
import Mathlib.FieldTheory.IntermediateField.Basic
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.FieldTheory.IsPerfectClosure
import Mathlib.FieldTheory.IsSepClosed
import Mathlib.FieldTheory.KrullTopology
import Mathlib.FieldTheory.KummerExtension
import Mathlib.FieldTheory.Minpoly.Basic
import Mathlib.FieldTheory.Minpoly.Field
import Mathlib.FieldTheory.Minpoly.IsIntegrallyClosed
import Mathlib.FieldTheory.Normal.Defs
import Mathlib.FieldTheory.Perfect
import Mathlib.FieldTheory.PolynomialGaloisGroup
import Mathlib.FieldTheory.SeparableClosure
import Mathlib.FieldTheory.SeparableDegree
import Mathlib.FieldTheory.SplittingField.Construction
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Incenter.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.RingedSpace.PresheafedSpace
import Mathlib.Geometry.RingedSpace.SheafedSpace
import Mathlib.Geometry.RingedSpace.Stalks
import Mathlib.GroupTheory.Abelianization.Defs
import Mathlib.GroupTheory.Commutator.Basic
import Mathlib.GroupTheory.Complement
import Mathlib.GroupTheory.Congruence.Defs
import Mathlib.GroupTheory.Congruence.Hom
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.Coset.Basic
import Mathlib.GroupTheory.Coset.Card
import Mathlib.GroupTheory.Coset.Defs
import Mathlib.GroupTheory.Coxeter.Basic
import Mathlib.GroupTheory.Coxeter.Matrix
import Mathlib.GroupTheory.Exponent
import Mathlib.GroupTheory.FiniteAbelian.Duality
import Mathlib.GroupTheory.FreeAbelianGroup
import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.GroupTheory.FreeGroup.GeneratorEquiv
import Mathlib.GroupTheory.GroupAction.Basic
import Mathlib.GroupTheory.GroupAction.Defs
import Mathlib.GroupTheory.GroupAction.DomAct.Basic
import Mathlib.GroupTheory.GroupAction.Hom
import Mathlib.GroupTheory.GroupAction.OfQuotient
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.GroupTheory.GroupAction.Ring
import Mathlib.GroupTheory.GroupAction.SubMulAction
import Mathlib.GroupTheory.GroupExtension.Basic
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.Index
import Mathlib.GroupTheory.MonoidLocalization.Away
import Mathlib.GroupTheory.MonoidLocalization.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.GroupTheory.OreLocalization.Basic
import Mathlib.GroupTheory.OreLocalization.OreSet
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.GroupTheory.QuotientGroup.Defs
import Mathlib.GroupTheory.QuotientGroup.UnitsModPow
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
import Mathlib.GroupTheory.Subgroup.Center
import Mathlib.LinearAlgebra.AffineSpace.AffineMap
import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Basic
import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Defs
import Mathlib.LinearAlgebra.AffineSpace.Combination
import Mathlib.LinearAlgebra.AffineSpace.Independent
import Mathlib.LinearAlgebra.AffineSpace.Simplex.Basic
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.Basis.Defs
import Mathlib.LinearAlgebra.Basis.Submodule
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.LinearAlgebra.CliffordAlgebra.Basic
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Complex.Module
import Mathlib.LinearAlgebra.DFinsupp
import Mathlib.LinearAlgebra.DirectSum.Finsupp
import Mathlib.LinearAlgebra.Dual.Defs
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.Finsupp.Defs
import Mathlib.LinearAlgebra.Finsupp.LSum
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.FreeModule.ModN
import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.LinearAlgebra.Matrix.Action
import Mathlib.LinearAlgebra.Matrix.Cartan.Basic
import Mathlib.LinearAlgebra.Matrix.Defs
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.DualNumber
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
import Mathlib.LinearAlgebra.Matrix.Hermitian
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.Projection
import Mathlib.LinearAlgebra.Projectivization.Action
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Projectivization.PSL.Stabilizer
import Mathlib.LinearAlgebra.QuadraticForm.Basic
import Mathlib.LinearAlgebra.QuadraticForm.Radical
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.Quotient.Bilinear
import Mathlib.LinearAlgebra.Quotient.Defs
import Mathlib.LinearAlgebra.Quotient.Pi
import Mathlib.LinearAlgebra.SModEq.Basic
import Mathlib.LinearAlgebra.SesquilinearForm.Basic
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.LinearAlgebra.Span.Defs
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basis
import Mathlib.LinearAlgebra.TensorAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Associator
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.LinearAlgebra.TensorProduct.Defs
import Mathlib.LinearAlgebra.TensorProduct.Map
import Mathlib.LinearAlgebra.TensorProduct.Opposite
import Mathlib.LinearAlgebra.TensorProduct.RightExactness
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.LinearAlgebra.Trace
import Mathlib.Logic.Embedding.Basic
import Mathlib.Logic.Equiv.Basic
import Mathlib.Logic.Equiv.Defs
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Logic.Equiv.Set
import Mathlib.Logic.Equiv.Sum
import Mathlib.Logic.Function.Basic
import Mathlib.Logic.Function.CompTypeclasses
import Mathlib.Logic.Function.Defs
import Mathlib.Logic.Function.Iterate
import Mathlib.Logic.Function.ULift
import Mathlib.Logic.Small.Basic
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
import Mathlib.MeasureTheory.Constructions.BorelSpace.Complex
import Mathlib.MeasureTheory.Group.Circle
import Mathlib.MeasureTheory.Integral.TorusIntegral
import Mathlib.MeasureTheory.MeasurableSpace.Basic
import Mathlib.MeasureTheory.MeasurableSpace.Constructions
import Mathlib.MeasureTheory.MeasurableSpace.Defs
import Mathlib.NumberTheory.Cyclotomic.Basic
import Mathlib.NumberTheory.DirichletCharacter.Basic
import Mathlib.NumberTheory.ModularForms.ArithmeticSubgroups
import Mathlib.NumberTheory.ModularForms.Cusps
import Mathlib.NumberTheory.ModularForms.EisensteinSeries.Defs
import Mathlib.NumberTheory.ModularForms.NormTrace
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.MulChar.Basic
import Mathlib.NumberTheory.MulChar.Duality
import Mathlib.NumberTheory.NumberField.Basic
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.Basic
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.ConvexBody
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.NormLeOne
import Mathlib.NumberTheory.NumberField.Completion.InfinitePlace
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.NumberField.InfinitePlace.Basic
import Mathlib.NumberTheory.NumberField.InfinitePlace.Embeddings
import Mathlib.NumberTheory.NumberField.InfinitePlace.Ramification
import Mathlib.NumberTheory.NumberField.Units.DirichletTheorem
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.HeightOneSpectrum
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.Real.GoldenRatio
import Mathlib.Order.Basic
import Mathlib.Order.BooleanAlgebra.Defs
import Mathlib.Order.BoundedOrder.Basic
import Mathlib.Order.Bounds.Defs
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Category.DistLat
import Mathlib.Order.Category.Lat
import Mathlib.Order.Category.LinOrd
import Mathlib.Order.Category.NonemptyFinLinOrd
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Category.Preord
import Mathlib.Order.CompleteBooleanAlgebra
import Mathlib.Order.CompleteLattice.Defs
import Mathlib.Order.Defs.Lattice
import Mathlib.Order.Defs.LinearOrder
import Mathlib.Order.Defs.PartialOrder
import Mathlib.Order.Defs.Prop
import Mathlib.Order.Disjoint
import Mathlib.Order.Filter.Cofinite
import Mathlib.Order.Filter.Defs
import Mathlib.Order.Fin.Basic
import Mathlib.Order.GaloisConnection.Basic
import Mathlib.Order.GaloisConnection.Defs
import Mathlib.Order.Heyting.Basic
import Mathlib.Order.Hom.Basic
import Mathlib.Order.Hom.Bounded
import Mathlib.Order.Hom.BoundedLattice
import Mathlib.Order.Hom.CompleteLattice
import Mathlib.Order.Hom.Lattice
import Mathlib.Order.Hom.PowersetCard
import Mathlib.Order.Hom.Set
import Mathlib.Order.Interval.Finset.Defs
import Mathlib.Order.Interval.Set.Defs
import Mathlib.Order.Lattice
import Mathlib.Order.Lattice.Nat
import Mathlib.Order.Lex
import Mathlib.Order.Monotone.Defs
import Mathlib.Order.NonemptyFiniteChains
import Mathlib.Order.Notation
import Mathlib.Order.OrderDual
import Mathlib.Order.OrderIsoNat
import Mathlib.Order.RelClasses
import Mathlib.Order.RelIso.Basic
import Mathlib.Order.SetNotation
import Mathlib.Order.Setoid.Basic
import Mathlib.Order.Shrink
import Mathlib.Order.Sum.Order
import Mathlib.Order.TypeTags
import Mathlib.Order.ULift
import Mathlib.Order.WithBot
import Mathlib.Order.WithBotTop
import Mathlib.Probability.Martingale.BorelCantelli
import Mathlib.Probability.Martingale.Upcrossing
import Mathlib.Probability.Process.HittingTime
import Mathlib.RepresentationTheory.Basic
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Equiv
import Mathlib.RepresentationTheory.FiniteIndex
import Mathlib.RepresentationTheory.Homological.FiniteCyclic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.FiniteCyclic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Shapiro
import Mathlib.RepresentationTheory.Homological.GroupHomology.Basic
import Mathlib.RepresentationTheory.Homological.GroupHomology.FiniteCyclic
import Mathlib.RepresentationTheory.Homological.GroupHomology.Functoriality
import Mathlib.RepresentationTheory.Homological.GroupHomology.LowDegree
import Mathlib.RepresentationTheory.Homological.GroupHomology.Shapiro
import Mathlib.RepresentationTheory.Homological.Resolution
import Mathlib.RepresentationTheory.Induced
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RepresentationTheory.Rep.Iso
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RepresentationTheory.Subrepresentation
import Mathlib.RingTheory.Adjoin.Polynomial.Basic
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.Algebraic.Defs
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Bialgebra.SymmetricAlgebra
import Mathlib.RingTheory.Coalgebra.Basic
import Mathlib.RingTheory.Congruence.Basic
import Mathlib.RingTheory.Congruence.Defs
import Mathlib.RingTheory.Congruence.Hom
import Mathlib.RingTheory.DedekindDomain.Ideal.Lemmas
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.RingTheory.Derivation.MapCoeffs
import Mathlib.RingTheory.DividedPowers.Basic
import Mathlib.RingTheory.DividedPowers.Padic
import Mathlib.RingTheory.DividedPowers.RatAlgebra
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Basic
import Mathlib.RingTheory.Extension.Generators
import Mathlib.RingTheory.Finiteness.Cardinality
import Mathlib.RingTheory.Finiteness.Cofinite
import Mathlib.RingTheory.Finiteness.Defs
import Mathlib.RingTheory.Flat.Basic
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.Frobenius
import Mathlib.RingTheory.GradedAlgebra.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Ideal
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Maps
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Submodule
import Mathlib.RingTheory.GradedAlgebra.RingHom
import Mathlib.RingTheory.Grassmannian
import Mathlib.RingTheory.Ideal.Defs
import Mathlib.RingTheory.Ideal.GoingUp
import Mathlib.RingTheory.Ideal.Lattice
import Mathlib.RingTheory.Ideal.Maps
import Mathlib.RingTheory.Ideal.Maximal
import Mathlib.RingTheory.Ideal.Nonunits
import Mathlib.RingTheory.Ideal.Norm.AbsNorm
import Mathlib.RingTheory.Ideal.Over
import Mathlib.RingTheory.Ideal.Prime
import Mathlib.RingTheory.Ideal.Prod
import Mathlib.RingTheory.Ideal.Pure
import Mathlib.RingTheory.Ideal.Quotient.Basic
import Mathlib.RingTheory.Ideal.Quotient.Defs
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.RingTheory.Ideal.Span
import Mathlib.RingTheory.Int.Basic
import Mathlib.RingTheory.IntegralClosure.Algebra.Defs
import Mathlib.RingTheory.IntegralClosure.IntegrallyClosed
import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Defs
import Mathlib.RingTheory.Invariant.Basic
import Mathlib.RingTheory.Jacobson.Radical
import Mathlib.RingTheory.Kaehler.Basic
import Mathlib.RingTheory.LocalRing.Basic
import Mathlib.RingTheory.LocalRing.Defs
import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
import Mathlib.RingTheory.LocalRing.MaximalIdeal.Defs
import Mathlib.RingTheory.LocalRing.ResidueField.Basic
import Mathlib.RingTheory.LocalRing.ResidueField.Defs
import Mathlib.RingTheory.LocalRing.ResidueField.Fiber
import Mathlib.RingTheory.LocalRing.ResidueField.Ideal
import Mathlib.RingTheory.LocalRing.RingHom.Basic
import Mathlib.RingTheory.Localization.AtPrime.Basic
import Mathlib.RingTheory.Localization.Away.AdjoinRoot
import Mathlib.RingTheory.Localization.Away.Basic
import Mathlib.RingTheory.Localization.Basic
import Mathlib.RingTheory.Localization.Defs
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.RingTheory.Noetherian.Defs
import Mathlib.RingTheory.OreLocalization.Basic
import Mathlib.RingTheory.OreLocalization.Ring
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
import Mathlib.RingTheory.Polynomial.Ideal
import Mathlib.RingTheory.Polynomial.Quotient
import Mathlib.RingTheory.PowerBasis
import Mathlib.RingTheory.PrincipalIdealDomain
import Mathlib.RingTheory.QuasiFinite.Basic
import Mathlib.RingTheory.RootsOfUnity.Basic
import Mathlib.RingTheory.RootsOfUnity.EnoughRootsOfUnity
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.RingTheory.Spectrum.Prime.Basic
import Mathlib.RingTheory.Spectrum.Prime.Defs
import Mathlib.RingTheory.Spectrum.Prime.RingHom
import Mathlib.RingTheory.Spectrum.Prime.Topology
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.RingTheory.TensorProduct.Maps
import Mathlib.RingTheory.TensorProduct.Pi
import Mathlib.RingTheory.TwoSidedIdeal.Basic
import Mathlib.RingTheory.TwoSidedIdeal.Operations
import Mathlib.RingTheory.Valuation.Basic
import Mathlib.RingTheory.Valuation.Quotient
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.Valuation.ValuationSubring
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.RingTheory.WittVector.Compare
import Mathlib.RingTheory.WittVector.Complete
import Mathlib.RingTheory.WittVector.Defs
import Mathlib.RingTheory.WittVector.Teichmuller
import Mathlib.RingTheory.WittVector.Truncated
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.SetTheory.Ordinal.Basic
import Mathlib.Tactic.Attr.Core
import Mathlib.Tactic.CancelDenoms.Core
import Mathlib.Tactic.CategoryTheory.Coherence.Basic
import Mathlib.Tactic.CategoryTheory.Elementwise
import Mathlib.Tactic.CategoryTheory.Monoidal.Normalize
import Mathlib.Tactic.CategoryTheory.Monoidal.PureCoherence
import Mathlib.Tactic.CategoryTheory.Reassoc
import Mathlib.Tactic.Contrapose
import Mathlib.Tactic.Linarith.Lemmas
import Mathlib.Tactic.Nontriviality.Core
import Mathlib.Tactic.NormNum.Basic
import Mathlib.Tactic.NormNum.Ineq
import Mathlib.Tactic.NormNum.Inv
import Mathlib.Tactic.NormNum.Pow
import Mathlib.Tactic.NormNum.Result
import Mathlib.Tactic.Positivity.Core
import Mathlib.Tactic.Ring.Basic
import Mathlib.Tactic.Ring.Common
import Mathlib.Tactic.Ring.RingNF
import Mathlib.Tactic.TermCongr
import Mathlib.Topology.Algebra.Algebra.Equiv
import Mathlib.Topology.Algebra.ContinuousAffineMap
import Mathlib.Topology.Algebra.ContinuousMonoidHom
import Mathlib.Topology.Algebra.FilterBasis
import Mathlib.Topology.Algebra.Group.ClosedSubgroup
import Mathlib.Topology.Algebra.Group.Quotient
import Mathlib.Topology.Algebra.InfiniteSum.Defs
import Mathlib.Topology.Algebra.InfiniteSum.Module
import Mathlib.Topology.Algebra.InfiniteSum.SummationFilter
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Algebra.Module.Complement
import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.Basic
import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.Quotient
import Mathlib.Topology.Algebra.Module.Equiv.Basic
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Algebra.Ring.Ideal
import Mathlib.Topology.Bornology.Basic
import Mathlib.Topology.Bornology.Constructions
import Mathlib.Topology.Category.TopCat.Basic
import Mathlib.Topology.Category.TopCat.OpenNhds
import Mathlib.Topology.Category.TopCat.Opens
import Mathlib.Topology.CompactOpen
import Mathlib.Topology.Constructions
import Mathlib.Topology.ContinuousMap.Defs
import Mathlib.Topology.Defs.Basic
import Mathlib.Topology.Defs.Filter
import Mathlib.Topology.Defs.Induced
import Mathlib.Topology.EMetricSpace.Defs
import Mathlib.Topology.Homeomorph.Defs
import Mathlib.Topology.Inseparable
import Mathlib.Topology.Instances.AddCircle.Defs
import Mathlib.Topology.Instances.AddCircle.Real
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.Topology.Maps.Strict.Basic
import Mathlib.Topology.Maps.Strict.Group
import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Topology.MetricSpace.Defs
import Mathlib.Topology.MetricSpace.IsometricSMul
import Mathlib.Topology.MetricSpace.Isometry
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.MetricSpace.Pseudo.Constructions
import Mathlib.Topology.MetricSpace.Pseudo.Defs
import Mathlib.Topology.Order
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Order.MonotoneContinuity
import Mathlib.Topology.Semicontinuity.Defs
import Mathlib.Topology.Sets.Opens
import Mathlib.Topology.Sheaves.CommRingCat
import Mathlib.Topology.Sheaves.LocallySurjective
import Mathlib.Topology.Sheaves.Presheaf
import Mathlib.Topology.Sheaves.Sheaf
import Mathlib.Topology.Sheaves.SheafCondition.Sites
import Mathlib.Topology.Sheaves.Skyscraper
import Mathlib.Topology.Sheaves.Stalks
import Mathlib.Topology.UniformSpace.Basic
import Mathlib.Topology.UniformSpace.Cauchy
import Mathlib.Topology.UniformSpace.Defs
import Mathlib.Topology.UnitInterval
import TrustAnnotations

/-! Generated by bridge-gen: the old versions rebuilt from the cone file, a goal for each
declaration it marks, and the bridges proved so far. -/

bridge_import "TauCetiBridges/From9a422c5.json"

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddMonoid.toOppositeAddAction.{u_3} : _root_.TauCetiBridges.From9a422c5.goal.AddMonoid.toOppositeAddAction.{u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddMonoid.toOppositeAddAction
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddMonoidHom.instDomMulActModule.{u_6, u_7, u_8} : _root_.TauCetiBridges.From9a422c5.goal.AddMonoidHom.instDomMulActModule.{u_6, u_7, u_8} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddMonoidHom.instDomMulActModule
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddMonoidHom.mulOp.{u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.AddMonoidHom.mulOp.{u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddMonoidHom.mulOp
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgEquiv.funUnique.{u_8, u_9, u_10} : _root_.TauCetiBridges.From9a422c5.goal.AlgEquiv.funUnique.{u_8, u_9, u_10} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgEquiv.funUnique
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.BoundedLatticeHom.toBoundedOrderHom.{u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.BoundedLatticeHom.toBoundedOrderHom.{u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.BoundedLatticeHom.toBoundedOrderHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.BoundedOrderHom.toBotHom.{u_6, u_7} : _root_.TauCetiBridges.From9a422c5.goal.BoundedOrderHom.toBotHom.{u_6, u_7} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.BoundedOrderHom.toBotHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.BoundedOrderHom.toTopHom.{u_6, u_7} : _root_.TauCetiBridges.From9a422c5.goal.BoundedOrderHom.toTopHom.{u_6, u_7} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.BoundedOrderHom.toTopHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.coproductIsCoproduct.{w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.coproductIsCoproduct.{w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.coproductIsCoproduct
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.productIsProduct.{w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.productIsProduct.{w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.productIsProduct
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Under.Hom.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Under.Hom.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Under.Hom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FixedDetMatrices.instSMulSpecialLinearGroupFixedDetMatrix.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.FixedDetMatrices.instSMulSpecialLinearGroupFixedDetMatrix.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FixedDetMatrices.instSMulSpecialLinearGroupFixedDetMatrix
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.HeytingHomClass.{u_6, u_7, u_8} : _root_.TauCetiBridges.From9a422c5.goal.HeytingHomClass.{u_6, u_7, u_8} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.HeytingHomClass
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Lat.hasForgetToPartOrd.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Lat.hasForgetToPartOrd.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Lat.hasForgetToPartOrd
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LinearMap.instModuleDomMulActOfSMulCommClass.{u_1, u_2, u_3, u_4, u_5} : _root_.TauCetiBridges.From9a422c5.goal.LinearMap.instModuleDomMulActOfSMulCommClass.{u_1, u_2, u_3, u_4, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LinearMap.instModuleDomMulActOfSMulCommClass
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.instAddCommGroup.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instAddCommGroup.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instAddCommGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.instAddCommMonoid.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instAddCommMonoid.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instAddCommMonoid
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.instAddGroup.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instAddGroup.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instAddGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.instAddMonoid.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instAddMonoid.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instAddMonoid
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.instAddZeroClass.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instAddZeroClass.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instAddZeroClass
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.instGroup.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instGroup.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.instMonoid.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instMonoid.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instMonoid
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.instMulOneClass.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instMulOneClass.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instMulOneClass
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MeasureTheory.leastGT.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.MeasureTheory.leastGT.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MeasureTheory.leastGT
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MeasureTheory.lowerCrossingTimeAux.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.MeasureTheory.lowerCrossingTimeAux.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MeasureTheory.lowerCrossingTimeAux
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Module.AEval.instModulePolynomial.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Module.AEval.instModulePolynomial.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Module.AEval.instModulePolynomial
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Monoid.toOppositeMulAction.{u_3} : _root_.TauCetiBridges.From9a422c5.goal.Monoid.toOppositeMulAction.{u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Monoid.toOppositeMulAction
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MulOpposite.instCommSemigroup.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.MulOpposite.instCommSemigroup.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MulOpposite.instCommSemigroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.OrderAddMonoidHom.comp.{u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.OrderAddMonoidHom.comp.{u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.OrderAddMonoidHom.comp
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.OrderHomClass.toLatticeHom.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.OrderHomClass.toLatticeHom.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.OrderHomClass.toLatticeHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.OrderIso.instEquivLike.{u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.OrderIso.instEquivLike.{u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.OrderIso.instEquivLike
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.OrderMonoidHom.comp.{u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.OrderMonoidHom.comp.{u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.OrderMonoidHom.comp
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PolynomialModule.polynomialModule.{u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.PolynomialModule.polynomialModule.{u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PolynomialModule.polynomialModule
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.RingHom.fromOpposite.{u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.RingHom.fromOpposite.{u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.RingHom.fromOpposite
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SymmetricAlgebra.lift.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.SymmetricAlgebra.lift.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SymmetricAlgebra.lift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.addCommGroup.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.addCommGroup.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.addCommGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.addCommMonoid.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.addCommMonoid.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.addCommMonoid
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.addGroup.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.addGroup.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.addGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.addMonoid.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.addMonoid.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.addMonoid
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.addZeroClass.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.addZeroClass.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.addZeroClass
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.commGroup.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.commGroup.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.commGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.commMonoid.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.commMonoid.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.commMonoid
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.divInvMonoid.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.divInvMonoid.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.divInvMonoid
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.group.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.group.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.group
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.groupWithZero.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.groupWithZero.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.groupWithZero
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.monoid.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.monoid.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.monoid
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.mulOneClass.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.mulOneClass.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.mulOneClass
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.semigroup.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.semigroup.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.semigroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.UpperSemicontinuous.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.UpperSemicontinuous.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.UpperSemicontinuous
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.UpperSemicontinuousAt.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.UpperSemicontinuousAt.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.UpperSemicontinuousAt
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.UpperSemicontinuousOn.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.UpperSemicontinuousOn.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.UpperSemicontinuousOn
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.affineSpan.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.affineSpan.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.affineSpan
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.instFunLikeOrderIso.{u_6, u_7} : _root_.TauCetiBridges.From9a422c5.goal.instFunLikeOrderIso.{u_6, u_7} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.instFunLikeOrderIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddCommGrpCat.uliftFunctor.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.AddCommGrpCat.uliftFunctor.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddCommGrpCat.uliftFunctor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddMonoidHom.mulUnop.{u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.AddMonoidHom.mulUnop.{u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddMonoidHom.mulUnop
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddSubgroup.toSubgroup.{u_2} : _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.toSubgroup.{u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.toSubgroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Affine.Simplex.orthogonalProjectionSpan.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Affine.Simplex.orthogonalProjectionSpan.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Affine.Simplex.orthogonalProjectionSpan
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AffineSubspace.instCompleteLattice.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.AffineSubspace.instCompleteLattice.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AffineSubspace.instCompleteLattice
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgHom.fromOpposite.{u_1, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.AlgHom.fromOpposite.{u_1, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgHom.fromOpposite
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Algebra.TensorProduct.piScalarRight.{u_1, u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Algebra.TensorProduct.piScalarRight.{u_1, u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Algebra.TensorProduct.piScalarRight
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.BoundedOrderHom.comp.{u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.BoundedOrderHom.comp.{u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.BoundedOrderHom.comp
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.isColimitOfHasCoproductOfPreservesColimit.{w, v₁, v₂, u₁, u₂} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.isColimitOfHasCoproductOfPreservesColimit.{w, v₁, v₂, u₁, u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.isColimitOfHasCoproductOfPreservesColimit
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.isLimitOfHasProductOfPreservesLimit.{w, v₁, v₂, u₁, u₂} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.isLimitOfHasProductOfPreservesLimit.{w, v₁, v₂, u₁, u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.isLimitOfHasProductOfPreservesLimit
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.LeftHomologyData.op.{v_1, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.LeftHomologyData.op.{v_1, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.LeftHomologyData.op
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.RightHomologyData.op.{v_1, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.RightHomologyData.op.{v_1, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.RightHomologyData.op
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.instCategoryUnder.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.instCategoryUnder.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.instCategoryUnder
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CommGroup.subgroupOrderIsoSubgroupMonoidHom.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CommGroup.subgroupOrderIsoSubgroupMonoidHom.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CommGroup.subgroupOrderIsoSubgroupMonoidHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Derivation.mapCoeffs.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Derivation.mapCoeffs.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Derivation.mapCoeffs
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.DividedPowers.IsDPMorphism.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.DividedPowers.IsDPMorphism.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.DividedPowers.IsDPMorphism
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.DividedPowers.ofInjective.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.DividedPowers.ofInjective.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.DividedPowers.ofInjective
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.DividedPowers.ofRingEquiv.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.DividedPowers.ofRingEquiv.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.DividedPowers.ofRingEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ExteriorAlgebra.ιInv.{u1, u2} : _root_.TauCetiBridges.From9a422c5.goal.ExteriorAlgebra.ιInv.{u1, u2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ExteriorAlgebra.ιInv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.GrpCat.uliftFunctor.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.GrpCat.uliftFunctor.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.GrpCat.uliftFunctor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.HomogeneousIdeal.map.{u_1, u_2, u_4, u_5, u_7} : _root_.TauCetiBridges.From9a422c5.goal.HomogeneousIdeal.map.{u_1, u_2, u_4, u_5, u_7} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.HomogeneousIdeal.map
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.prod.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.prod.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.prod
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.under.{u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.under.{u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.under
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsDedekindDomain.HeightOneSpectrum.comap.{u_1, u_4} : _root_.TauCetiBridges.From9a422c5.goal.IsDedekindDomain.HeightOneSpectrum.comap.{u_1, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsDedekindDomain.HeightOneSpectrum.comap
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsSymmetricAlgebra.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.IsSymmetricAlgebra.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsSymmetricAlgebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsometryEquiv.addRight.{v} : _root_.TauCetiBridges.From9a422c5.goal.IsometryEquiv.addRight.{v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsometryEquiv.addRight
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsometryEquiv.subLeft.{v} : _root_.TauCetiBridges.From9a422c5.goal.IsometryEquiv.subLeft.{v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsometryEquiv.subLeft
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsometryEquiv.subRight.{v} : _root_.TauCetiBridges.From9a422c5.goal.IsometryEquiv.subRight.{v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsometryEquiv.subRight
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LinOrd.hasForgetToLat.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.LinOrd.hasForgetToLat.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LinOrd.hasForgetToLat
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LinearMap.ofAEval.{u_1, u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.LinearMap.ofAEval.{u_1, u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LinearMap.ofAEval
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Localization.localRingHom.{u_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Localization.localRingHom.{u_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Localization.localRingHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.coeFnAddMonoidHom.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.coeFnAddMonoidHom.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.coeFnAddMonoidHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.comapAddMonoidHom.{u_1, u_2, u_6} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.comapAddMonoidHom.{u_1, u_2, u_6} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.comapAddMonoidHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.comapMonoidHom.{u_1, u_2, u_6} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.comapMonoidHom.{u_1, u_2, u_6} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.comapMonoidHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.constAddMonoidHom.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.constAddMonoidHom.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.constAddMonoidHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.constMonoidHom.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.constMonoidHom.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.constMonoidHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.instCommRing.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instCommRing.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instCommRing
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.instCommSemiring.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instCommSemiring.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instCommSemiring
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.instNonAssocRing.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instNonAssocRing.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instNonAssocRing
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.instNonAssocSemiring.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instNonAssocSemiring.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instNonAssocSemiring
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.instNonUnitalNonAssocSemiring.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instNonUnitalNonAssocSemiring.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instNonUnitalNonAssocSemiring
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.instRing.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instRing.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instRing
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.instSemiring.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instSemiring.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instSemiring
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.mapAddMonoidHom.{u_1, u_2, u_6} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.mapAddMonoidHom.{u_1, u_2, u_6} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.mapAddMonoidHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.mapMonoidHom.{u_1, u_2, u_6} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.mapMonoidHom.{u_1, u_2, u_6} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.mapMonoidHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MeasureTheory.upperCrossingTime._f.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.MeasureTheory.upperCrossingTime._f.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MeasureTheory.upperCrossingTime._f
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Module.Basis.addSubgroupOfClosure.{u_4, u_5, u_6} : _root_.TauCetiBridges.From9a422c5.goal.Module.Basis.addSubgroupOfClosure.{u_4, u_5, u_6} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Module.Basis.addSubgroupOfClosure
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MonoidWithZero.toOppositeMulActionWithZero.{u_2} : _root_.TauCetiBridges.From9a422c5.goal.MonoidWithZero.toOppositeMulActionWithZero.{u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MonoidWithZero.toOppositeMulActionWithZero
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MulOpposite.instCommMonoid.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.MulOpposite.instCommMonoid.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MulOpposite.instCommMonoid
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.NNReal.agmSequences : _root_.TauCetiBridges.From9a422c5.goal.NNReal.agmSequences := by
  delta _root_.TauCetiBridges.From9a422c5.goal.NNReal.agmSequences
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.NNReal.sqrtHom : _root_.TauCetiBridges.From9a422c5.goal.NNReal.sqrtHom := by
  delta _root_.TauCetiBridges.From9a422c5.goal.NNReal.sqrtHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Nat.nth : _root_.TauCetiBridges.From9a422c5.goal.Nat.nth := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Nat.nth
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.OrderIso.Icc.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.OrderIso.Icc.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.OrderIso.Icc
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.OrderIso.Ici.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.OrderIso.Ici.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.OrderIso.Ici
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.OrderIso.Iic.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.OrderIso.Iic.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.OrderIso.Iic
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.OrderIso.arrowCongr.{u_6, u_7, u_8, u_9} : _root_.TauCetiBridges.From9a422c5.goal.OrderIso.arrowCongr.{u_6, u_7, u_8, u_9} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.OrderIso.arrowCongr
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.OrderIso.equivalence.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.OrderIso.equivalence.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.OrderIso.equivalence
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.OrderIso.sumCongr.{u_4, u_5, u_6, u_7} : _root_.TauCetiBridges.From9a422c5.goal.OrderIso.sumCongr.{u_4, u_5, u_6, u_7} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.OrderIso.sumCongr
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.OrderIso.sumLexCongr.{u_4, u_5, u_6, u_7} : _root_.TauCetiBridges.From9a422c5.goal.OrderIso.sumLexCongr.{u_4, u_5, u_6, u_7} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.OrderIso.sumLexCongr
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.OrderIso.toCompleteLatticeHom.{u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.OrderIso.toCompleteLatticeHom.{u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.OrderIso.toCompleteLatticeHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.OrderIso.toGaloisInsertion.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.OrderIso.toGaloisInsertion.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.OrderIso.toGaloisInsertion
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.OrderIso.toHomeomorph.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.OrderIso.toHomeomorph.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.OrderIso.toHomeomorph
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.OrderMonoidWithZeroHom.comp.{u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.OrderMonoidWithZeroHom.comp.{u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.OrderMonoidWithZeroHom.comp
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ordinal.ToType.toOrd.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Ordinal.ToType.toOrd.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ordinal.ToType.toOrd
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PartOrd.Iso.mk.{u} : _root_.TauCetiBridges.From9a422c5.goal.PartOrd.Iso.mk.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PartOrd.Iso.mk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PolynomialModule.equivPolynomialSelf.{u_2} : _root_.TauCetiBridges.From9a422c5.goal.PolynomialModule.equivPolynomialSelf.{u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PolynomialModule.equivPolynomialSelf
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PrimeSpectrum.comap.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.PrimeSpectrum.comap.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PrimeSpectrum.comap
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.leftRel.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.leftRel.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.leftRel
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.leftRel.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.leftRel.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.leftRel
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rat.HeightOneSpectrum.natGenerator.{u_2} : _root_.TauCetiBridges.From9a422c5.goal.Rat.HeightOneSpectrum.natGenerator.{u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rat.HeightOneSpectrum.natGenerator
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSet.Subcomplex.N.opEquiv.{u} : _root_.TauCetiBridges.From9a422c5.goal.SSet.Subcomplex.N.opEquiv.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSet.Subcomplex.N.opEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSet.isColimitChainComplexXCofan.{w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.SSet.isColimitChainComplexXCofan.{w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSet.isColimitChainComplexXCofan
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSet.stdSimplex.faceRepresentableBy.{u} : _root_.TauCetiBridges.From9a422c5.goal.SSet.stdSimplex.faceRepresentableBy.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSet.stdSimplex.faceRepresentableBy
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SheafOfModules.isColimitFreeCofan.{u, v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.SheafOfModules.isColimitFreeCofan.{u, v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SheafOfModules.isColimitFreeCofan
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SkyscraperPresheafFunctor.map'.{u, v, w} : _root_.TauCetiBridges.From9a422c5.goal.SkyscraperPresheafFunctor.map'.{u, v, w} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SkyscraperPresheafFunctor.map'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.toAddSubgroup.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.toAddSubgroup.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.toAddSubgroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SymmetricAlgebra.algebraMapInv.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.SymmetricAlgebra.algebraMapInv.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SymmetricAlgebra.algebraMapInv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SymmetricAlgebra.equivMvPolynomial.{uκ, uR, uM} : _root_.TauCetiBridges.From9a422c5.goal.SymmetricAlgebra.equivMvPolynomial.{uκ, uR, uM} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SymmetricAlgebra.equivMvPolynomial
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TopCat.Presheaf.IsLocallySurjective.{v, u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.IsLocallySurjective.{v, u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.IsLocallySurjective
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TopCat.Presheaf.pushforward.{w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.pushforward.{w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.pushforward
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TopCat.Presheaf.stalkFunctor.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.stalkFunctor.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.stalkFunctor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TopCat.Sheaf.forget.{w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.TopCat.Sheaf.forget.{w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TopCat.Sheaf.forget
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TopCat.Sheaf.restrictHomEquivHom.{w, v, u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.TopCat.Sheaf.restrictHomEquivHom.{w, v, u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TopCat.Sheaf.restrictHomEquivHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.addMonoidWithOne.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.addMonoidWithOne.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.addMonoidWithOne
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.distribSMul'.{u, v, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.distribSMul'.{u, v, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.distribSMul'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.mulAction.{u, v, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.mulAction.{u, v, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.mulAction
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.nonUnitalNonAssocSemiring.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.nonUnitalNonAssocSemiring.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.nonUnitalNonAssocSemiring
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.normedAddCommGroup.{u_3, u_6} : _root_.TauCetiBridges.From9a422c5.goal.ULift.normedAddCommGroup.{u_3, u_6} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.normedAddCommGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.seminormedAddCommGroup.{u_3, u_6} : _root_.TauCetiBridges.From9a422c5.goal.ULift.seminormedAddCommGroup.{u_3, u_6} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.seminormedAddCommGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.intrinsicFrontier.{u_1, u_2, u_5} : _root_.TauCetiBridges.From9a422c5.goal.intrinsicFrontier.{u_1, u_2, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.intrinsicFrontier
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.intrinsicInterior.{u_1, u_2, u_5} : _root_.TauCetiBridges.From9a422c5.goal.intrinsicInterior.{u_1, u_2, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.intrinsicInterior
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.uliftZMultiplesHom.{u} : _root_.TauCetiBridges.From9a422c5.goal.uliftZMultiplesHom.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.uliftZMultiplesHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddCommGrpCat.coyonedaObjIsoForget.{u} : _root_.TauCetiBridges.From9a422c5.goal.AddCommGrpCat.coyonedaObjIsoForget.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddCommGrpCat.coyonedaObjIsoForget
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddCommGrpCat.uliftZMultiplesAddEquiv.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AddCommGrpCat.uliftZMultiplesAddEquiv.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddCommGrpCat.uliftZMultiplesAddEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddSubgroup.toSubgroup'.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.toSubgroup'.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.toSubgroup'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Affine.Simplex.altitudeFoot.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Affine.Simplex.altitudeFoot.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Affine.Simplex.altitudeFoot
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AffineBasis.{u₁, u₂, u₃, u₄} : _root_.TauCetiBridges.From9a422c5.goal.AffineBasis.{u₁, u₂, u₃, u₄} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AffineBasis
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Algebra.Extension.ker.{w, u, v} : _root_.TauCetiBridges.From9a422c5.goal.Algebra.Extension.ker.{w, u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Algebra.Extension.ker
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Algebra.FinitePresentation.{w₁, w₂} : _root_.TauCetiBridges.From9a422c5.goal.Algebra.FinitePresentation.{w₁, w₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Algebra.FinitePresentation
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgebraicGeometry.PresheafedSpace.Hom.{v_1, u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.AlgebraicGeometry.PresheafedSpace.Hom.{v_1, u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgebraicGeometry.PresheafedSpace.Hom
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgebraicGeometry.StructureSheaf.Localizations.comapFun.{u} : _root_.TauCetiBridges.From9a422c5.goal.AlgebraicGeometry.StructureSheaf.Localizations.comapFun.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgebraicGeometry.StructureSheaf.Localizations.comapFun
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.BoundedLatticeHom.comp.{u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.BoundedLatticeHom.comp.{u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.BoundedLatticeHom.comp
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.BoxIntegral.IntegrationParams.instBoundedOrder : _root_.TauCetiBridges.From9a422c5.goal.BoxIntegral.IntegrationParams.instBoundedOrder := by
  delta _root_.TauCetiBridges.From9a422c5.goal.BoxIntegral.IntegrationParams.instBoundedOrder
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ComposableArrows.opEquivalence.{v_1, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ComposableArrows.opEquivalence.{v_1, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ComposableArrows.opEquivalence
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.CokernelCofork.isColimitOfIsColimitOfIff'.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.CokernelCofork.isColimitOfIsColimitOfIff'.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.CokernelCofork.isColimitOfIsColimitOfIff'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.PreservesCoproduct.iso.{w, v₁, v₂, u₁, u₂} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.PreservesCoproduct.iso.{w, v₁, v₂, u₁, u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.PreservesCoproduct.iso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.PreservesProduct.iso.{w, v₁, v₂, u₁, u₂} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.PreservesProduct.iso.{w, v₁, v₂, u₁, u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.PreservesProduct.iso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.coequalizerIsCoequalizer.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.coequalizerIsCoequalizer.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.coequalizerIsCoequalizer
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.cokernelIsCokernel.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.cokernelIsCokernel.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.cokernelIsCokernel
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.MorphismProperty.underObj.{v_3, u_3} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.MorphismProperty.underObj.{v_3, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.MorphismProperty.underObj
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.cyclesOpIso.{v_1, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.cyclesOpIso.{v_1, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.cyclesOpIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.leftHomologyOpIso.{v_1, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.leftHomologyOpIso.{v_1, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.leftHomologyOpIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.opcyclesOpIso.{v_1, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.opcyclesOpIso.{v_1, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.opcyclesOpIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Under.forget.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Under.forget.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Under.forget
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Under.isoMk.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Under.isoMk.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Under.isoMk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.DividedPowers.Quotient.OfSurjective.dividedPowers.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.DividedPowers.Quotient.OfSurjective.dividedPowers.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.DividedPowers.Quotient.OfSurjective.dividedPowers
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.HomogeneousIdeal.irrelevant.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.HomogeneousIdeal.irrelevant.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.HomogeneousIdeal.irrelevant
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.LiesOver.{u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.LiesOver.{u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.LiesOver
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsAdjoinRoot.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.IsAdjoinRoot.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsAdjoinRoot
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsDedekindDomain.HeightOneSpectrum.equivOfRingEquiv.{u_1, u_4} : _root_.TauCetiBridges.From9a422c5.goal.IsDedekindDomain.HeightOneSpectrum.equivOfRingEquiv.{u_1, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsDedekindDomain.HeightOneSpectrum.equivOfRingEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsDedekindDomain.HeightOneSpectrum.under.{u_4, u_6} : _root_.TauCetiBridges.From9a422c5.goal.IsDedekindDomain.HeightOneSpectrum.under.{u_4, u_6} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsDedekindDomain.HeightOneSpectrum.under
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsPRadical.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.IsPRadical.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsPRadical
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsSymmetricAlgebra.equiv.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.IsSymmetricAlgebra.equiv.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsSymmetricAlgebra.equiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.KaehlerDifferential.ideal.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.KaehlerDifferential.ideal.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.KaehlerDifferential.ideal
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LinearEquiv.ofAEval.{u_1, u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.LinearEquiv.ofAEval.{u_1, u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LinearEquiv.ofAEval
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.comapRingHom.{u_1, u_2, u_6} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.comapRingHom.{u_1, u_2, u_6} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.comapRingHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.constRingHom.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.constRingHom.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.constRingHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.instModule.{u_1, u_2, u_5} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instModule.{u_1, u_2, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instModule
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.mapRingHom.{u_1, u_2, u_6} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.mapRingHom.{u_1, u_2, u_6} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.mapRingHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Module.Basis.symmetricAlgebra.{uκ, uR, uM} : _root_.TauCetiBridges.From9a422c5.goal.Module.Basis.symmetricAlgebra.{uκ, uR, uM} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Module.Basis.symmetricAlgebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Module.annihilator.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Module.annihilator.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Module.annihilator
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MulChar.subgroupOrderIsoSubgroupMulChar.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.MulChar.subgroupOrderIsoSubgroupMulChar.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MulChar.subgroupOrderIsoSubgroupMulChar
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MulOpposite.instCommRing.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.MulOpposite.instCommRing.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MulOpposite.instCommRing
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MulOpposite.instCommSemiring.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.MulOpposite.instCommSemiring.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MulOpposite.instCommSemiring
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PadicInt.dividedPowers : _root_.TauCetiBridges.From9a422c5.goal.PadicInt.dividedPowers := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PadicInt.dividedPowers
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PrimeSpectrum.homeomorphOfRingEquiv.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.PrimeSpectrum.homeomorphOfRingEquiv.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PrimeSpectrum.homeomorphOfRingEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.con.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.con.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.con
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.instHasQuotientAddSubgroup.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.instHasQuotientAddSubgroup.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.instHasQuotientAddSubgroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.leftRelDecidable.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.leftRelDecidable.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.leftRelDecidable
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.con.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.con.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.con
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.instHasQuotientSubgroup.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.instHasQuotientSubgroup.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.instHasQuotientSubgroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.leftRelDecidable.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.leftRelDecidable.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.leftRelDecidable
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.RingEquiv.idealComapOrderIso.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.RingEquiv.idealComapOrderIso.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.RingEquiv.idealComapOrderIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.RingHom.liftOfRightInverseAux.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.RingHom.liftOfRightInverseAux.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.RingHom.liftOfRightInverseAux
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.RingHom.op.{u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.RingHom.op.{u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.RingHom.op
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSet.Subcomplex.Pairing.op.{u} : _root_.TauCetiBridges.From9a422c5.goal.SSet.Subcomplex.Pairing.op.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSet.Subcomplex.Pairing.op
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSet.stdSimplex.faceSingletonComplIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.SSet.stdSimplex.faceSingletonComplIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSet.stdSimplex.faceSingletonComplIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Semiring.toOppositeModule.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Semiring.toOppositeModule.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Semiring.toOppositeModule
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Set.powersetCard.permOfDisjoint.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Set.powersetCard.permOfDisjoint.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Set.powersetCard.permOfDisjoint
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SheafOfModules.freeHomEquiv.{u, v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.SheafOfModules.freeHomEquiv.{u, v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SheafOfModules.freeHomEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SheafOfModules.mapFreeIso.{u, v₁, v₂, u₁, u₂} : _root_.TauCetiBridges.From9a422c5.goal.SheafOfModules.mapFreeIso.{u, v₁, v₂, u₁, u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SheafOfModules.mapFreeIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SimplexCategory.toCat : _root_.TauCetiBridges.From9a422c5.goal.SimplexCategory.toCat := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SimplexCategory.toCat
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.strictPeriods.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.strictPeriods.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.strictPeriods
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.toAddSubgroup'.{u_2} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.toAddSubgroup'.{u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.toAddSubgroup'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.quotientRel.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotientRel.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotientRel
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SymmetricAlgebra.instBialgebra.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.SymmetricAlgebra.instBialgebra.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SymmetricAlgebra.instBialgebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TopCat.Presheaf.Pushforward.comp.{w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.Pushforward.comp.{w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.Pushforward.comp
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TopCat.Presheaf.pushforwardEq.{w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.pushforwardEq.{w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.pushforwardEq
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TopCat.Presheaf.stalk.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.stalk.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.stalk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TopologicalSpace.Opens.mapMapIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.TopologicalSpace.Opens.mapMapIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TopologicalSpace.Opens.mapMapIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TrivSqZeroExt.kerIdeal.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.TrivSqZeroExt.kerIdeal.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TrivSqZeroExt.kerIdeal
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.addCommMonoidWithOne.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.addCommMonoidWithOne.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.addCommMonoidWithOne
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.addGroupWithOne.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.addGroupWithOne.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.addGroupWithOne
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.distribMulAction.{u, v, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.distribMulAction.{u, v, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.distribMulAction
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.distribMulAction'.{u, v, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.distribMulAction'.{u, v, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.distribMulAction'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.module'.{u, v, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.module'.{u, v, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.module'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.nonUnitalSemiring.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.nonUnitalSemiring.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.nonUnitalSemiring
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.skyscraperPresheafFunctor.{u, v, w} : _root_.TauCetiBridges.From9a422c5.goal.skyscraperPresheafFunctor.{u, v, w} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.skyscraperPresheafFunctor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddAction.ofQuotientStabilizer.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.AddAction.ofQuotientStabilizer.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddAction.ofQuotientStabilizer
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddAction.quotient.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.AddAction.quotient.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddAction.quotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddAut.mulRight.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AddAut.mulRight.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddAut.mulRight
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddCircle.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AddCircle.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddCircle
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddGroup.Abelianization.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AddGroup.Abelianization.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddGroup.Abelianization
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddSubgroup.index.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.index.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.index
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddSubgroup.orderIsoAddCon.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.orderIsoAddCon.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.orderIsoAddCon
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddSubgroup.quotientMapOfLE.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.quotientMapOfLE.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.quotientMapOfLE
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Affine.Simplex.height.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Affine.Simplex.height.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Affine.Simplex.height
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgHom.mulLeftRight.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.AlgHom.mulLeftRight.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgHom.mulLeftRight
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgHom.toUnder.{u} : _root_.TauCetiBridges.From9a422c5.goal.AlgHom.toUnder.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgHom.toUnder
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Algebra.Extension.Hom.mapKer.{w, u, v, u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Algebra.Extension.Hom.mapKer.{w, u, v, u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Algebra.Extension.Hom.mapKer
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Algebra.Generators.ker.{w, u, v} : _root_.TauCetiBridges.From9a422c5.goal.Algebra.Generators.ker.{w, u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Algebra.Generators.ker
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgebraicGeometry.PresheafedSpace.restrictStalkIso.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.AlgebraicGeometry.PresheafedSpace.restrictStalkIso.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgebraicGeometry.PresheafedSpace.restrictStalkIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.BddDistLat.instCategory.{u} : _root_.TauCetiBridges.From9a422c5.goal.BddDistLat.instCategory.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.BddDistLat.instCategory
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.BoxIntegral.IntegrationParams.GP : _root_.TauCetiBridges.From9a422c5.goal.BoxIntegral.IntegrationParams.GP := by
  delta _root_.TauCetiBridges.From9a422c5.goal.BoxIntegral.IntegrationParams.GP
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.leftHomologyDataShortComplex.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.leftHomologyDataShortComplex.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.leftHomologyDataShortComplex
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ComposableArrows.Exact.cokerIsoKer.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ComposableArrows.Exact.cokerIsoKer.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ComposableArrows.Exact.cokerIsoKer
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ComposableArrows.IsComplex.cokerToKer.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ComposableArrows.IsComplex.cokerToKer.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ComposableArrows.IsComplex.cokerToKer
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.cokernel.desc.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.cokernel.desc.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.cokernel.desc
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.isColimitOfHasCoequalizerOfPreservesColimit.{v₁, v₂, u₁, u₂} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.isColimitOfHasCoequalizerOfPreservesColimit.{v₁, v₂, u₁, u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.isColimitOfHasCoequalizerOfPreservesColimit
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.isColimitOfHasCokernelOfPreservesColimit.{v₁, v₂, u₁, u₂} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.isColimitOfHasCokernelOfPreservesColimit.{v₁, v₂, u₁, u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.isColimitOfHasCokernelOfPreservesColimit
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.sigmaConstObjCompIso.{w, v', v, u', u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.sigmaConstObjCompIso.{w, v', v, u', u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.sigmaConstObjCompIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Over.opEquivOpUnder.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Over.opEquivOpUnder.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Over.opEquivOpUnder
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.LeftHomologyData.ofHasKernelOfHasCokernel.{v_1, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.LeftHomologyData.ofHasKernelOfHasCokernel.{v_1, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.LeftHomologyData.ofHasKernelOfHasCokernel
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.homologyOpIso.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.homologyOpIso.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.homologyOpIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Under.lift.{v₁, u₁, v_1, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Under.lift.{v₁, u₁, v_1, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Under.lift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Under.post.{v₁, v₂, u₁, u₂} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Under.post.{v₁, v₂, u₁, u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Under.post
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.nerve.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerve.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerve
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CochainComplex.HomComplex.CohomologyClass.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CommRingCat.toAlgHom.{u} : _root_.TauCetiBridges.From9a422c5.goal.CommRingCat.toAlgHom.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CommRingCat.toAlgHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Complex.cauSeqIm : _root_.TauCetiBridges.From9a422c5.goal.Complex.cauSeqIm := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Complex.cauSeqIm
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Complex.cauSeqRe : _root_.TauCetiBridges.From9a422c5.goal.Complex.cauSeqRe := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Complex.cauSeqRe
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.DiscreteTiling.PlacedTile.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.DiscreteTiling.PlacedTile.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.DiscreteTiling.PlacedTile
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.DualNumber.lift.{u_1, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.DualNumber.lift.{u_1, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.DualNumber.lift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Function.Periodic.lift.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Function.Periodic.lift.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Function.Periodic.lift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Group.Abelianization.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Group.Abelianization.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Group.Abelianization
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.HomologicalComplex.cyclesOpIso.{u_1, v_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.cyclesOpIso.{u_1, v_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.cyclesOpIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.HomologicalComplex.extend.leftHomologyData.isColimitCokernelCofork.{u_1, u_2, v_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.extend.leftHomologyData.isColimitCokernelCofork.{u_1, u_2, v_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.extend.leftHomologyData.isColimitCokernelCofork
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.HomologicalComplex.opcyclesOpIso.{u_1, v_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.opcyclesOpIso.{u_1, v_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.opcyclesOpIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.ringCon.{u} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.ringCon.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.ringCon
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsCyclotomicExtension.Rat.subgroupGalEquivSubgroupChar.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.IsCyclotomicExtension.Rat.subgroupGalEquivSubgroupChar.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsCyclotomicExtension.Rat.subgroupGalEquivSubgroupChar
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.comapₗ.{u_1, u_2, u_6, u_7} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.comapₗ.{u_1, u_2, u_6, u_7} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.comapₗ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.constₗ.{u_1, u_2, u_6} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.constₗ.{u_1, u_2, u_6} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.constₗ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.instAlgebra.{u_1, u_2, u_5} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instAlgebra.{u_1, u_2, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.instAlgebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.mapₗ.{u_1, u_2, u_6, u_7} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.mapₗ.{u_1, u_2, u_6, u_7} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.mapₗ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.ProjGenLinGroup.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjGenLinGroup.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjGenLinGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.ProjectiveSpecialLinearGroup.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjectiveSpecialLinearGroup.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjectiveSpecialLinearGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.dualNumberEquiv.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.dualNumberEquiv.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.dualNumberEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.vecMulLinear.{u_1, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.vecMulLinear.{u_1, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.vecMulLinear
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MulAction.ofQuotientStabilizer.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.MulAction.ofQuotientStabilizer.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MulAction.ofQuotientStabilizer
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MulAction.quotient.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.MulAction.quotient.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MulAction.quotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PresentedGroup.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.PresentedGroup.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PresentedGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PresheafOfModules.instModuleCarrierStalkCommRingCatCarrierAbPresheafOpensCarrier.{u} : _root_.TauCetiBridges.From9a422c5.goal.PresheafOfModules.instModuleCarrierStalkCommRingCatCarrierAbPresheafOpensCarrier.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PresheafOfModules.instModuleCarrierStalkCommRingCatCarrierAbPresheafOpensCarrier
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PresheafOfModules.instModuleCarrierStalkRingCatCarrierAbPresheafOpensCarrier.{u} : _root_.TauCetiBridges.From9a422c5.goal.PresheafOfModules.instModuleCarrierStalkRingCatCarrierAbPresheafOpensCarrier.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PresheafOfModules.instModuleCarrierStalkRingCatCarrierAbPresheafOpensCarrier
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.Quotient.addGroup.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.Quotient.addGroup.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.Quotient.addGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.automorphize.{u_10, u_12} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.automorphize.{u_10, u_12} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.automorphize
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.instDecidableEqQuotientAddSubgroupOfDecidablePredMem.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.instDecidableEqQuotientAddSubgroupOfDecidablePredMem.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.instDecidableEqQuotientAddSubgroupOfDecidablePredMem
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.instTopologicalSpace.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.instTopologicalSpace.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.instTopologicalSpace
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.measurableSpace.{u_6} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.measurableSpace.{u_6} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.measurableSpace
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.mk.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.mk.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.mk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.prodEquiv.match_3.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.prodEquiv.match_3.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.prodEquiv.match_3
  intros
  with_reducible_and_instances rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.quotientRightRelEquivQuotientLeftRel.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.quotientRightRelEquivQuotientLeftRel.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.quotientRightRelEquivQuotientLeftRel
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.Quotient.group.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.Quotient.group.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.Quotient.group
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.automorphize.{u_10, u_12} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.automorphize.{u_10, u_12} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.automorphize
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.fintype.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.fintype.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.fintype
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.instDecidableEqQuotientSubgroupOfDecidablePredMem.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.instDecidableEqQuotientSubgroupOfDecidablePredMem.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.instDecidableEqQuotientSubgroupOfDecidablePredMem
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.instTopologicalSpace.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.instTopologicalSpace.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.instTopologicalSpace
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.measurableSpace.{u_6} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.measurableSpace.{u_6} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.measurableSpace
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.mk.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.mk.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.mk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.prodEquiv.match_3.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.prodEquiv.match_3.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.prodEquiv.match_3
  intros
  with_reducible_and_instances rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.quotientRightRelEquivQuotientLeftRel.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientRightRelEquivQuotientLeftRel.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientRightRelEquivQuotientLeftRel
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.RingEquiv.moduleEndSelf.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.RingEquiv.moduleEndSelf.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.RingEquiv.moduleEndSelf
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.RingEquiv.moduleEndSelfOp.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.RingEquiv.moduleEndSelfOp.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.RingEquiv.moduleEndSelfOp
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.RingHom.liftOfRightInverse.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.RingHom.liftOfRightInverse.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.RingHom.liftOfRightInverse
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.RingHom.unop.{u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.RingHom.unop.{u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.RingHom.unop
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSetPair.isColimitCokernelCoforkChainComplexFunctorLeftToRight.{w, v_1, u_1} : _root_.TauCetiBridges.From9a422c5.goal.SSetPair.isColimitCokernelCoforkChainComplexFunctorLeftToRight.{w, v_1, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSetPair.isColimitCokernelCoforkChainComplexFunctorLeftToRight
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Set.powersetCard.sign.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Set.powersetCard.sign.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Set.powersetCard.sign
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SheafOfModules.GeneratingSections.{u, v', u'} : _root_.TauCetiBridges.From9a422c5.goal.SheafOfModules.GeneratingSections.{u, v', u'} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SheafOfModules.GeneratingSections
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SheafOfModules.freeSection.{u, v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.SheafOfModules.freeSection.{u, v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SheafOfModules.freeSection
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.index.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.index.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.index
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.orderIsoCon.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.orderIsoCon.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.orderIsoCon
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.periods.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.periods.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.periods
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.quotientMapOfLE.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.quotientMapOfLE.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.quotientMapOfLE
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.annihilator.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.annihilator.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.annihilator
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.hasQuotient.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.hasQuotient.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.hasQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TopCat.Presheaf.germ.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.germ.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.germ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TopCat.Presheaf.stalkPushforward.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.stalkPushforward.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.stalkPushforward
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TopCat.Presheaf.stalkSpecializes.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.stalkSpecializes.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.stalkSpecializes
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TwoSidedIdeal.instSMulMulOppositeSubtypeMem.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.TwoSidedIdeal.instSMulMulOppositeSubtypeMem.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TwoSidedIdeal.instSMulMulOppositeSubtypeMem
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.moduleEquiv.{u, v, w} : _root_.TauCetiBridges.From9a422c5.goal.ULift.moduleEquiv.{u, v, w} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.moduleEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.nonAssocSemiring.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.nonAssocSemiring.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.nonAssocSemiring
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.normedSpace.{u_1, u_3, u_6} : _root_.TauCetiBridges.From9a422c5.goal.ULift.normedSpace.{u_1, u_3, u_6} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.normedSpace
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Units.ModPow.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Units.ModPow.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Units.ModPow
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.skyscraperPresheafStalkOfSpecializes.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.skyscraperPresheafStalkOfSpecializes.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.skyscraperPresheafStalkOfSpecializes
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.skyscraperSheafFunctor.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.skyscraperSheafFunctor.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.skyscraperSheafFunctor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddAction.orbitEquivQuotientStabilizer.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.AddAction.orbitEquivQuotientStabilizer.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddAction.orbitEquivQuotientStabilizer
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddSubgroup.FiniteIndex.{u_3} : _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.FiniteIndex.{u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.FiniteIndex
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddSubgroup.addGroupEquivQuotientProdAddSubgroup.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.addGroupEquivQuotientProdAddSubgroup.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.addGroupEquivQuotientProdAddSubgroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddSubgroup.quotientEquivOfEq.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.quotientEquivOfEq.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.quotientEquivOfEq
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddSubgroup.relIndex.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.relIndex.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.relIndex
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Affine.Simplex.excenterWeightsUnnorm.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Affine.Simplex.excenterWeightsUnnorm.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Affine.Simplex.excenterWeightsUnnorm
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgEquiv.moduleEndSelf.{u_8, u_9} : _root_.TauCetiBridges.From9a422c5.goal.AlgEquiv.moduleEndSelf.{u_8, u_9} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgEquiv.moduleEndSelf
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgHom.op.{u_1, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.AlgHom.op.{u_1, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgHom.op
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Algebra.Presentation.{t, w, u, v} : _root_.TauCetiBridges.From9a422c5.goal.Algebra.Presentation.{t, w, u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Algebra.Presentation
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgebraicGeometry.StructureSheaf.toStalk.{u} : _root_.TauCetiBridges.From9a422c5.goal.AlgebraicGeometry.StructureSheaf.toStalk.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgebraicGeometry.StructureSheaf.toStalk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.BddDistLat.instConcreteCategoryBoundedLatticeHomCarrier.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.BddDistLat.instConcreteCategoryBoundedLatticeHomCarrier.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.BddDistLat.instConcreteCategoryBoundedLatticeHomCarrier
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.cyclesIso.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.cyclesIso.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.cyclesIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.descOpcycles.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.descOpcycles.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.descOpcycles
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.fromOpcycles.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.fromOpcycles.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.fromOpcycles
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.opcyclesIsoKernel.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.opcyclesIsoKernel.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.opcyclesIsoKernel
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.coimageImageComparison.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.coimageImageComparison.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.coimageImageComparison
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.factorThruCoimage.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.factorThruCoimage.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.factorThruCoimage
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Codiscrete.equivFun.{u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Codiscrete.equivFun.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Codiscrete.equivFun
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.PreservesCoequalizer.iso.{v₁, v₂, u₁, u₂} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.PreservesCoequalizer.iso.{v₁, v₂, u₁, u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.PreservesCoequalizer.iso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.PreservesCokernel.iso.{v₁, v₂, u₁, u₂} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.PreservesCokernel.iso.{v₁, v₂, u₁, u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.PreservesCokernel.iso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.coker.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.coker.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.coker
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.cokernel.desc'.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.cokernel.desc'.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.cokernel.desc'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.cokernel.map.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.cokernel.map.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.cokernel.map
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.cokernelCompIsIso.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.cokernelCompIsIso.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.cokernelCompIsIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.cokernelComparison.{v, v₂, u, u₂} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.cokernelComparison.{v, v₂, u, u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.cokernelComparison
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.cokernelEpiComp.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.cokernelEpiComp.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.cokernelEpiComp
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Nerve.strictSegal.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Nerve.strictSegal.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Nerve.strictSegal
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.Exact.isColimitCoimage.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.Exact.isColimitCoimage.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.Exact.isColimitCoimage
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.leftHomologyIsoCokernelLift.{v_1, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.leftHomologyIsoCokernelLift.{v_1, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.leftHomologyIsoCokernelLift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.opcyclesIsoCokernel.{v_1, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.opcyclesIsoCokernel.{v_1, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.opcyclesIsoCokernel
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Under.postEquiv.{v₁, v₂, u₁, u₂} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Under.postEquiv.{v₁, v₂, u₁, u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Under.postEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Under.pushout.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Under.pushout.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Under.pushout
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.kernelCokernelCompSequence.isColimit.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.kernelCokernelCompSequence.isColimit.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.kernelCokernelCompSequence.isColimit
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.nerve.edgeMk.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerve.edgeMk.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerve.edgeMk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.nerve.homEquiv.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerve.homEquiv.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerve.homEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.nerve.representableBy.{u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerve.representableBy.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerve.representableBy
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.nerveMap.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerveMap.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerveMap
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CharacterModule.{uA} : _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.{uA} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CharacterModule
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CliffordAlgebraDualNumber.equiv.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.CliffordAlgebraDualNumber.equiv.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CliffordAlgebraDualNumber.equiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CochainComplex.HomComplex.CohomologyClass.mk.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.mk.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.mk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CochainComplex.HomComplex.instAddCommGroupCohomologyClass.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.instAddCommGroupCohomologyClass.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.instAddCommGroupCohomologyClass
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Complex.limAux : _root_.TauCetiBridges.From9a422c5.goal.Complex.limAux := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Complex.limAux
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ContinuousLinearEquiv.ulift.{u_1, u_4, u_9} : _root_.TauCetiBridges.From9a422c5.goal.ContinuousLinearEquiv.ulift.{u_1, u_4, u_9} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ContinuousLinearEquiv.ulift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CoxeterMatrix.Group.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.CoxeterMatrix.Group.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CoxeterMatrix.Group
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FGModuleRepr.repr.{u} : _root_.TauCetiBridges.From9a422c5.goal.FGModuleRepr.repr.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FGModuleRepr.repr
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FreeAddCommGroup.{u} : _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FreeCommGroup.{u} : _root_.TauCetiBridges.From9a422c5.goal.FreeCommGroup.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FreeCommGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.HomologicalComplex.extend.leftHomologyData.{u_1, u_2, v_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.extend.leftHomologyData.{u_1, u_2, v_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.extend.leftHomologyData
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.HomologicalComplex.homologyOp.{u_1, v_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.homologyOp.{u_1, v_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.homologyOp
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.HomologicalComplex.truncLE'XIsoCycles.{u_1, u_2, v_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.truncLE'XIsoCycles.{u_1, u_2, v_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.truncLE'XIsoCycles
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.instHasQuotient.{u} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.instHasQuotient.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.instHasQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsAzumaya.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.IsAzumaya.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsAzumaya
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsCyclotomicExtension.Rat.intermediateFieldEquivSubgroupChar.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.IsCyclotomicExtension.Rat.intermediateFieldEquivSubgroupChar.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsCyclotomicExtension.Rat.intermediateFieldEquivSubgroupChar
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LieSubmodule.instHasQuotient.{u, v, w} : _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.instHasQuotient.{u, v, w} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.instHasQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LinearMap.toMatrixRight'.{u_1, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.LinearMap.toMatrixRight'.{u_1, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LinearMap.toMatrixRight'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.comapₐ.{u_1, u_2, u_6, u_7} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.comapₐ.{u_1, u_2, u_6, u_7} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.comapₐ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.congrLeftₗ.{u_1, u_2, u_6, u_7} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.congrLeftₗ.{u_1, u_2, u_6, u_7} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.congrLeftₗ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LocallyConstant.constₐ.{u_1, u_2, u_6} : _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.constₐ.{u_1, u_2, u_6} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LocallyConstant.constₐ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.instGroupProjGenLinGroup.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.instGroupProjGenLinGroup.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.instGroupProjGenLinGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ModN.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.ModN.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ModN
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Module.Relations.Quotient.{w₀, w₁, u} : _root_.TauCetiBridges.From9a422c5.goal.Module.Relations.Quotient.{w₀, w₁, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Module.Relations.Quotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ModuleCat.uliftFunctor.{v', v, u} : _root_.TauCetiBridges.From9a422c5.goal.ModuleCat.uliftFunctor.{v', v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ModuleCat.uliftFunctor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MulAction.equivSubgroupOrbitsQuotientGroup.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.MulAction.equivSubgroupOrbitsQuotientGroup.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MulAction.equivSubgroupOrbitsQuotientGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MulAction.orbitEquivQuotientStabilizer.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.MulAction.orbitEquivQuotientStabilizer.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MulAction.orbitEquivQuotientStabilizer
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuadraticAlgebra.algEquivDualNumber.{u_2} : _root_.TauCetiBridges.From9a422c5.goal.QuadraticAlgebra.algEquivDualNumber.{u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuadraticAlgebra.algEquivDualNumber
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.Quotient.addCommGroup.{u_5} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.Quotient.addCommGroup.{u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.Quotient.addCommGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.equivIcoMod.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.equivIcoMod.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.equivIcoMod
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.equivIocMod.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.equivIocMod.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.equivIocMod
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.lift.{u_1, u_4} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.lift.{u_1, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.lift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.mk'.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.mk'.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.mk'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.prodEquiv.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.prodEquiv.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.prodEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.quotientEquivSelf.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.quotientEquivSelf.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.quotientEquivSelf
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.Quotient.commGroup.{u_5} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.Quotient.commGroup.{u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.Quotient.commGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.fintypeQuotientRightRel.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.fintypeQuotientRightRel.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.fintypeQuotientRightRel
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.instInhabitedQuotientSubgroup.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.instInhabitedQuotientSubgroup.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.instInhabitedQuotientSubgroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.lift.{u_1, u_4} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.lift.{u_1, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.lift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.mk'.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.mk'.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.mk'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.prodEquiv.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.prodEquiv.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.prodEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.quotientEquivSelf.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientEquivSelf.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientEquivSelf
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientModule.Quotient.topologicalSpace.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.QuotientModule.Quotient.topologicalSpace.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientModule.Quotient.topologicalSpace
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.Coinvariants.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Representation.Coinvariants.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.Coinvariants
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.ofQuotient.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Representation.ofQuotient.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.ofQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.RingHom.liftOfSurjective.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.RingHom.liftOfSurjective.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.RingHom.liftOfSurjective
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSet.chainComplexFunctorObjCompMapIso.{w, v, v', u, u'} : _root_.TauCetiBridges.From9a422c5.goal.SSet.chainComplexFunctorObjCompMapIso.{w, v, v', u, u'} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSet.chainComplexFunctorObjCompMapIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSet.coherentIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.SSet.coherentIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSet.coherentIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSet.prodStdSimplex.isoNerve.{u} : _root_.TauCetiBridges.From9a422c5.goal.SSet.prodStdSimplex.isoNerve.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSet.prodStdSimplex.isoNerve
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSet.stdSimplex.isoNerve.{u} : _root_.TauCetiBridges.From9a422c5.goal.SSet.stdSimplex.isoNerve.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSet.stdSimplex.isoNerve
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSetPair.isColimitCokernelCoforkChainComplex.{w, v_1, u_1} : _root_.TauCetiBridges.From9a422c5.goal.SSetPair.isColimitCokernelCoforkChainComplex.{w, v_1, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSetPair.isColimitCokernelCoforkChainComplex
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SheafOfModules.freeMap.{u, v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.SheafOfModules.freeMap.{u, v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SheafOfModules.freeMap
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.StalkSkyscraperPresheafAdjunctionAuxs.counit.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.StalkSkyscraperPresheafAdjunctionAuxs.counit.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.StalkSkyscraperPresheafAdjunctionAuxs.counit
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.StalkSkyscraperPresheafAdjunctionAuxs.toSkyscraperPresheaf.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.StalkSkyscraperPresheafAdjunctionAuxs.toSkyscraperPresheaf.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.StalkSkyscraperPresheafAdjunctionAuxs.toSkyscraperPresheaf
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.FiniteIndex.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.FiniteIndex.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.FiniteIndex
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.IsComplement.leftQuotientEquiv.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.IsComplement.leftQuotientEquiv.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.IsComplement.leftQuotientEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.IsRegularAtInfty.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.IsRegularAtInfty.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.IsRegularAtInfty
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.fintypeOfIndexNeZero.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.fintypeOfIndexNeZero.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.fintypeOfIndexNeZero
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.groupEquivQuotientProdSubgroup.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.groupEquivQuotientProdSubgroup.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.groupEquivQuotientProdSubgroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.instInhabitedLeftTransversal.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.instInhabitedLeftTransversal.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.instInhabitedLeftTransversal
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.quotientEquivOfEq.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.quotientEquivOfEq.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.quotientEquivOfEq
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.quotientEquivProdOfLE'.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.quotientEquivProdOfLE'.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.quotientEquivProdOfLE'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.quotientSubgroupOfEmbeddingOfLE.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.quotientSubgroupOfEmbeddingOfLE.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.quotientSubgroupOfEmbeddingOfLE
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.relIndex.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.relIndex.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.relIndex
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.fintype.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.fintype.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.fintype
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.instSMul'.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.instSMul'.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.instSMul'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.instZeroQuotient.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.instZeroQuotient.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.instZeroQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.mk.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.mk.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.mk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.cardQuot.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.cardQuot.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.cardQuot
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TopCat.Presheaf.algebra_section_stalk.{v} : _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.algebra_section_stalk.{v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.algebra_section_stalk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TopCat.Presheaf.stalkCongr.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.stalkCongr.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.stalkCongr
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TopCat.Presheaf.Γgerm.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.Γgerm.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TopCat.Presheaf.Γgerm
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TruncatedWittVector.truncate.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.TruncatedWittVector.truncate.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TruncatedWittVector.truncate
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.TwoSidedIdeal.rightModule.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.TwoSidedIdeal.rightModule.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.TwoSidedIdeal.rightModule
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.semiring.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.semiring.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.semiring
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.UnitAddCircle : _root_.TauCetiBridges.From9a422c5.goal.UnitAddCircle := by
  delta _root_.TauCetiBridges.From9a422c5.goal.UnitAddCircle
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.commAlgCatEquivUnder.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.commAlgCatEquivUnder.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.commAlgCatEquivUnder
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.instGroupPresentedGroup.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.instGroupPresentedGroup.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.instGroupPresentedGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.instMulActionSubtypeGeneralLinearGroupFinOfNatNatRealMemSubgroupQuotientSubgroupOf : _root_.TauCetiBridges.From9a422c5.goal.instMulActionSubtypeGeneralLinearGroupFinOfNatNatRealMemSubgroupQuotientSubgroupOf := by
  delta _root_.TauCetiBridges.From9a422c5.goal.instMulActionSubtypeGeneralLinearGroupFinOfNatNatRealMemSubgroupQuotientSubgroupOf
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.instMulSemiringActionQuotientSubgroupSubtypeMemSubalgebraSubalgebra.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.instMulSemiringActionQuotientSubgroupSubtypeMemSubalgebraSubalgebra.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.instMulSemiringActionQuotientSubgroupSubtypeMemSubalgebraSubalgebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.instMulSemiringActionQuotientSubgroupSubtypeMemSubringSubring.{u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.instMulSemiringActionQuotientSubgroupSubtypeMemSubringSubring.{u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.instMulSemiringActionQuotientSubgroupSubtypeMemSubringSubring
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddAction.selfEquivSigmaOrbitsQuotientStabilizer'.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.AddAction.selfEquivSigmaOrbitsQuotientStabilizer'.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddAction.selfEquivSigmaOrbitsQuotientStabilizer'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddCircle.equivIco.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AddCircle.equivIco.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddCircle.equivIco
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddCircle.equivIoc.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AddCircle.equivIoc.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddCircle.equivIoc
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddCommGrpCat.cokernelCocone.{u} : _root_.TauCetiBridges.From9a422c5.goal.AddCommGrpCat.cokernelCocone.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddCommGrpCat.cokernelCocone
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddCommGrpCat.cokernelIsoQuotient.{u} : _root_.TauCetiBridges.From9a422c5.goal.AddCommGrpCat.cokernelIsoQuotient.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddCommGrpCat.cokernelIsoQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddGroup.instAddCommGroupAbelianization.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AddGroup.instAddCommGroupAbelianization.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddGroup.instAddCommGroupAbelianization
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddSubgroup.IsFiniteRelIndex.{u_3} : _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.IsFiniteRelIndex.{u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddSubgroup.IsFiniteRelIndex
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Affine.Simplex.excenterWeights.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Affine.Simplex.excenterWeights.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Affine.Simplex.excenterWeights
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgHom.opComm.{u_1, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.AlgHom.opComm.{u_1, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgHom.opComm
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgHom.unop.{u_1, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.AlgHom.unop.{u_1, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgHom.unop
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgebraicGeometry.StructureSheaf.stalkAlgebra.{u} : _root_.TauCetiBridges.From9a422c5.goal.AlgebraicGeometry.StructureSheaf.stalkAlgebra.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgebraicGeometry.StructureSheaf.stalkAlgebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.BddDistLat.ofHom.{u} : _root_.TauCetiBridges.From9a422c5.goal.BddDistLat.ofHom.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.BddDistLat.ofHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Bimod.TensorBimod.actLeft.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.Bimod.TensorBimod.actLeft.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Bimod.TensorBimod.actLeft
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Bimod.TensorBimod.actRight.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.Bimod.TensorBimod.actRight.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Bimod.TensorBimod.actRight
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.FunctorCategory.imageObjIso.{z, w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.FunctorCategory.imageObjIso.{z, w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.FunctorCategory.imageObjIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.PreservesImage.iso.{v₁, v₂, u₁, u₂} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.PreservesImage.iso.{v₁, v₂, u₁, u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.PreservesImage.iso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.kernelSequenceOpcycles.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.kernelSequenceOpcycles.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.kernelSequenceOpcycles
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.opcyclesMap.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.opcyclesMap.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.opcyclesMap
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.δFromOpcycles.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.δFromOpcycles.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.δFromOpcycles
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.πE.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.πE.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.πE
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.coimageImageComparisonFunctor.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.coimageImageComparisonFunctor.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.coimageImageComparisonFunctor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.coimageStrongEpiMonoFactorisation.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.coimageStrongEpiMonoFactorisation.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.coimageStrongEpiMonoFactorisation
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.ofCoimageImageComparisonIsIso.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.ofCoimageImageComparisonIsIso.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.ofCoimageImageComparisonIsIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Limits.cokernel.mapIso.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.cokernel.mapIso.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Limits.cokernel.mapIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.NonPreadditiveAbelian.epiIsCokernelOfKernel.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.NonPreadditiveAbelian.epiIsCokernelOfKernel.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.NonPreadditiveAbelian.epiIsCokernelOfKernel
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.homologyIsoCokernelLift.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.homologyIsoCokernelLift.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.homologyIsoCokernelLift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.kernelCokernelCompSequence.snakeInput.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.kernelCokernelCompSequence.snakeInput.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.kernelCokernelCompSequence.snakeInput
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.nerveFunctor.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerveFunctor.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerveFunctor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CharacterModule.instAddCommGroup.{uA} : _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.instAddCommGroup.{uA} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.instAddCommGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CharacterModule.instFunLikeAddCircleRatOfNat.{uA} : _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.instFunLikeAddCircleRatOfNat.{uA} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.instFunLikeAddCircleRatOfNat
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CharacterModule.int : _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.int := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.int
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CochainComplex.HomComplex.CohomologyClass.descAddMonoidHom.{v, u, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.descAddMonoidHom.{v, u, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.descAddMonoidHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CochainComplex.HomComplex.CohomologyClass.mkAddMonoidHom.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.mkAddMonoidHom.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.mkAddMonoidHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CoxeterSystem.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CoxeterSystem.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CoxeterSystem
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Group.instCommGroupAbelianization.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Group.instCommGroupAbelianization.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Group.instCommGroupAbelianization
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.HomologicalComplex.extend.homologyData.{u_1, u_2, v_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.extend.homologyData.{u_1, u_2, v_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.extend.homologyData
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.HomologicalComplex.homologyUnop.{u_1, v_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.homologyUnop.{u_1, v_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.homologyUnop
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.one.{u} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.one.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.one
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.instHasQuotient_1.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.instHasQuotient_1.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.instHasQuotient_1
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LieSubmodule.Quotient.mk.{u, v, w} : _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.mk.{u, v, w} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.mk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LinearIsometryEquiv.ulift.{u_1, u_4, u_9} : _root_.TauCetiBridges.From9a422c5.goal.LinearIsometryEquiv.ulift.{u_1, u_4, u_9} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LinearIsometryEquiv.ulift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.ProjGenLinGroup.lift.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjGenLinGroup.lift.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjGenLinGroup.lift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.ProjGenLinGroup.mk.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjGenLinGroup.mk.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjGenLinGroup.mk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.ToLieAlgebra.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.ToLieAlgebra.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.ToLieAlgebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.toLinearMapRight'.{u_1, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.toLinearMapRight'.{u_1, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.toLinearMapRight'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Module.IsTorsionBySet.hasSMul.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Module.IsTorsionBySet.hasSMul.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Module.IsTorsionBySet.hasSMul
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MonoidHom.domRestrictHomKerEquiv.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.MonoidHom.domRestrictHomKerEquiv.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MonoidHom.domRestrictHomKerEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MulAction.instQuotientSubgroupElemFixedPointsSubtypeMem.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.MulAction.instQuotientSubgroupElemFixedPointsSubtypeMem.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MulAction.instQuotientSubgroupElemFixedPointsSubtypeMem
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MulAction.selfEquivSigmaOrbitsQuotientStabilizer'.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.MulAction.selfEquivSigmaOrbitsQuotientStabilizer'.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MulAction.selfEquivSigmaOrbitsQuotientStabilizer'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PSL.iwasawaT.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.PSL.iwasawaT.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PSL.iwasawaT
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PartOrd.nerveFunctor.{u} : _root_.TauCetiBridges.From9a422c5.goal.PartOrd.nerveFunctor.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PartOrd.nerveFunctor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PresentedGroup.mk.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.PresentedGroup.mk.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PresentedGroup.mk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PresentedGroup.toGroup.{u_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.PresentedGroup.toGroup.{u_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PresentedGroup.toGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Projectivization.PSLAction.toPermHom.{u_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Projectivization.PSLAction.toPermHom.{u_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Projectivization.PSLAction.toPermHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.kerLift.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.kerLift.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.kerLift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.liftEquiv.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.liftEquiv.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.liftEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.map.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.map.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.map
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.prodAddEquiv.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.prodAddEquiv.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.prodAddEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.quotientAddEquivOfEq.{u} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.quotientAddEquivOfEq.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.quotientAddEquivOfEq
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.rangeKerLift.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.rangeKerLift.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.rangeKerLift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.zmodModule.{u_3} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.zmodModule.{u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.zmodModule
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.kerLift.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.kerLift.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.kerLift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.liftEquiv.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.liftEquiv.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.liftEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.map.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.map.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.map
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.prodMulEquiv.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.prodMulEquiv.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.prodMulEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.quotientMulEquivOfEq.{u} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientMulEquivOfEq.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientMulEquivOfEq
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.rangeKerLift.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.rangeKerLift.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.rangeKerLift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.ofQuotient.{u, v, u_1} : _root_.TauCetiBridges.From9a422c5.goal.Rep.ofQuotient.{u, v, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.ofQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.IndV.{u_1, u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Representation.IndV.{u_1, u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.IndV
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.quotientToInvariants.{u_1, u_2, u_5} : _root_.TauCetiBridges.From9a422c5.goal.Representation.quotientToInvariants.{u_1, u_2, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.quotientToInvariants
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SModEq.{u_1, u_4} : _root_.TauCetiBridges.From9a422c5.goal.SModEq.{u_1, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SModEq
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSet.Truncated.HomotopyCategory.homToNerveMk.{u} : _root_.TauCetiBridges.From9a422c5.goal.SSet.Truncated.HomotopyCategory.homToNerveMk.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSet.Truncated.HomotopyCategory.homToNerveMk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSet.coherentIso.x₀.{u} : _root_.TauCetiBridges.From9a422c5.goal.SSet.coherentIso.x₀.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSet.coherentIso.x₀
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSet.coherentIso.x₁.{u} : _root_.TauCetiBridges.From9a422c5.goal.SSet.coherentIso.x₁.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSet.coherentIso.x₁
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSetPair.isColimitCokernelCoforkChainComplexX.{w, v_1, u_1} : _root_.TauCetiBridges.From9a422c5.goal.SSetPair.isColimitCokernelCoforkChainComplexX.{w, v_1, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSetPair.isColimitCokernelCoforkChainComplexX
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.StalkSkyscraperPresheafAdjunctionAuxs.unit.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.StalkSkyscraperPresheafAdjunctionAuxs.unit.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.StalkSkyscraperPresheafAdjunctionAuxs.unit
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.IsComplement'.QuotientMulEquiv.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.IsComplement'.QuotientMulEquiv.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.IsComplement'.QuotientMulEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.IsFiniteRelIndex.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.IsFiniteRelIndex.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.IsFiniteRelIndex
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subgroup.quotientEquivProdOfLE.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Subgroup.quotientEquivProdOfLE.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subgroup.quotientEquivProdOfLE
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.addMonoid.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.addMonoid.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.addMonoid
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.instSMul.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.instSMul.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.instSMul
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.mulAction'.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.mulAction'.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.mulAction'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.smulZeroClass'.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.smulZeroClass'.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.smulZeroClass'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.algebra.{u_1, u_2, u_4} : _root_.TauCetiBridges.From9a422c5.goal.ULift.algebra.{u_1, u_2, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.algebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.commSemiring.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.commSemiring.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.commSemiring
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.module.{u, v, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.module.{u, v, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.module
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.ring.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.ring.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.ring
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.UnitAddTorus.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.UnitAddTorus.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.UnitAddTorus
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.WittVector.lift.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.WittVector.lift.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.WittVector.lift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ZMod.toAddCircle : _root_.TauCetiBridges.From9a422c5.goal.ZMod.toAddCircle := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ZMod.toAddCircle
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.instAddCommGroupFreeAddCommGroup.{u} : _root_.TauCetiBridges.From9a422c5.goal.instAddCommGroupFreeAddCommGroup.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.instAddCommGroupFreeAddCommGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.instCommGroupFreeCommGroup.{u} : _root_.TauCetiBridges.From9a422c5.goal.instCommGroupFreeCommGroup.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.instCommGroupFreeCommGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddAction.selfEquivOrbitsQuotientProd'.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.AddAction.selfEquivOrbitsQuotientProd'.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddAction.selfEquivOrbitsQuotientProd'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddAction.selfEquivSigmaOrbitsQuotientStabilizer.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.AddAction.selfEquivSigmaOrbitsQuotientStabilizer.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddAction.selfEquivSigmaOrbitsQuotientStabilizer
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddCircle.liftIco.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.AddCircle.liftIco.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddCircle.liftIco
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddCommGrpCat.cokernelIsColimit.{u} : _root_.TauCetiBridges.From9a422c5.goal.AddCommGrpCat.cokernelIsColimit.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddCommGrpCat.cokernelIsColimit
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddGroup.Abelianization.of.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AddGroup.Abelianization.of.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddGroup.Abelianization.of
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Affine.Simplex.exsphere.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Affine.Simplex.exsphere.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Affine.Simplex.exsphere
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgHom.IsArithFrobAt.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.AlgHom.IsArithFrobAt.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgHom.IsArithFrobAt
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Algebra.TensorProduct.opAlgEquiv.{u_1, u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Algebra.TensorProduct.opAlgEquiv.{u_1, u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Algebra.TensorProduct.opAlgEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgebraicClosure.{u} : _root_.TauCetiBridges.From9a422c5.goal.AlgebraicClosure.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgebraicClosure
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Bimod.tensorBimod.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.Bimod.tensorBimod.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Bimod.tensorBimod
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.FunctorCategory.coimageObjIso.{z, w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.FunctorCategory.coimageObjIso.{z, w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.FunctorCategory.coimageObjIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.PreservesCoimage.iso.{v₁, v₂, u₁, u₂} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.PreservesCoimage.iso.{v₁, v₂, u₁, u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.PreservesCoimage.iso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.cokernelSequenceCyclesE.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.cokernelSequenceCyclesE.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.cokernelSequenceCyclesE
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.cokernelSequenceE.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.cokernelSequenceE.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.cokernelSequenceE
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.liftOpcycles.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.liftOpcycles.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.liftOpcycles
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.opcyclesToE.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.opcyclesToE.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.opcyclesToE
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.rightHomologyDataShortComplex.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.rightHomologyDataShortComplex.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.rightHomologyDataShortComplex
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.sequenceΨ.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.sequenceΨ.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.sequenceΨ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.coimageIsoImage'.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.coimageIsoImage'.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.coimageIsoImage'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.epiIsCokernelOfKernel.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.epiIsCokernelOfKernel.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.epiIsCokernelOfKernel
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Nerve.nerveFunctor₂.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Nerve.nerveFunctor₂.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Nerve.nerveFunctor₂
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CharacterModule.instModule.{uR, uA} : _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.instModule.{uR, uA} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.instModule
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CharacterModule.int.divByNat : _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.int.divByNat := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.int.divByNat
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CochainComplex.HomComplex.CohomologyClass.instSMul.{v, u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.instSMul.{v, u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.instSMul
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CochainComplex.HomComplex.CohomologyClass.toHom.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.toHom.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.toHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CochainComplex.HomComplex.leftHomologyData'.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.leftHomologyData'.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.leftHomologyData'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Complex.UnitClosedDisc.coe : _root_.TauCetiBridges.From9a422c5.goal.Complex.UnitClosedDisc.coe := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Complex.UnitClosedDisc.coe
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Complex.UnitDisc.coe : _root_.TauCetiBridges.From9a422c5.goal.Complex.UnitDisc.coe := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Complex.UnitDisc.coe
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FGModuleRepr.instAddCommGroupRepr.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.FGModuleRepr.instAddCommGroupRepr.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FGModuleRepr.instAddCommGroupRepr
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Group.Abelianization.of.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Group.Abelianization.of.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Group.Abelianization.of
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.GroupExtension.quotientRangeInlEquivRight.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.GroupExtension.quotientRangeInlEquivRight.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.GroupExtension.quotientRangeInlEquivRight
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.HomologicalComplex.extend.homologyData'.{u_1, u_2, v_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.extend.homologyData'.{u_1, u_2, v_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.extend.homologyData'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.InfiniteGalois.normalAutEquivQuotient.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.InfiniteGalois.normalAutEquivQuotient.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.InfiniteGalois.normalAutEquivQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsGalois.normalAutEquivQuotient.{u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.IsGalois.normalAutEquivQuotient.{u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsGalois.normalAutEquivQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsLocalRing.ResidueField.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LieAlgebra.g₂.{u} : _root_.TauCetiBridges.From9a422c5.goal.LieAlgebra.g₂.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LieAlgebra.g₂
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LieSubmodule.Quotient.lieQuotientHasBracket.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.lieQuotientHasBracket.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.lieQuotientHasBracket
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.ProjGenLinGroup.map.{u_1, u_2, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjGenLinGroup.map.{u_1, u_2, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjGenLinGroup.map
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.ProjGenLinGroup.mulActionOfGL.{u_1, u_2, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjGenLinGroup.mulActionOfGL.{u_1, u_2, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjGenLinGroup.mulActionOfGL
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.ProjGenLinGroup.signDet.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjGenLinGroup.signDet.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjGenLinGroup.signDet
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.SpecialLinearGroup.toPGL.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.SpecialLinearGroup.toPGL.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.SpecialLinearGroup.toPGL
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.toLinearEquivRight'OfInv.{u_1, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.toLinearEquivRight'OfInv.{u_1, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.toLinearEquivRight'OfInv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ModN.liftEquiv.{u_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.ModN.liftEquiv.{u_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ModN.liftEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ModP.{u₂} : _root_.TauCetiBridges.From9a422c5.goal.ModP.{u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ModP
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Module.Relations.instAddCommGroupQuotient.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Module.Relations.instAddCommGroupQuotient.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Module.Relations.instAddCommGroupQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MulAction.selfEquivOrbitsQuotientProd'.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.MulAction.selfEquivOrbitsQuotientProd'.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MulAction.selfEquivOrbitsQuotientProd'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MulAction.selfEquivSigmaOrbitsQuotientStabilizer.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.MulAction.selfEquivSigmaOrbitsQuotientStabilizer.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MulAction.selfEquivSigmaOrbitsQuotientStabilizer
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MulDistribMulAction.instQuotientSubgroupSubtypeMemSubgroup.{u_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.MulDistribMulAction.instQuotientSubgroupSubtypeMemSubgroup.{u_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MulDistribMulAction.instQuotientSubgroupSubtypeMemSubgroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.NormedAlgebra.complexToReal.{u_2} : _root_.TauCetiBridges.From9a422c5.goal.NormedAlgebra.complexToReal.{u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.NormedAlgebra.complexToReal
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.NormedSpace.complexToReal.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.NormedSpace.complexToReal.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.NormedSpace.complexToReal
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.NumberField.InfinitePlace.Completion.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.NumberField.InfinitePlace.Completion.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.NumberField.InfinitePlace.Completion
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.NumberField.InfinitePlace.LiesOver.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.NumberField.InfinitePlace.LiesOver.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.NumberField.InfinitePlace.LiesOver
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PresentedGroup.map.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.PresentedGroup.map.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PresentedGroup.map
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PresentedGroup.of.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.PresentedGroup.of.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PresentedGroup.of
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Projectivization.instMulActionProjectiveSpecialLinearGroupForall.{u_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Projectivization.instMulActionProjectiveSpecialLinearGroupForall.{u_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Projectivization.instMulActionProjectiveSpecialLinearGroupForall
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.addEquivPiModRangeNSMulAddMonoidHom.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.addEquivPiModRangeNSMulAddMonoidHom.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.addEquivPiModRangeNSMulAddMonoidHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.congr.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.congr.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.congr
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.quotientKerEquivOfRightInverse.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.quotientKerEquivOfRightInverse.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.quotientKerEquivOfRightInverse
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.quotientKerEquivRange.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.quotientKerEquivRange.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.quotientKerEquivRange
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.quotientQuotientEquivQuotientAux.{u} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.quotientQuotientEquivQuotientAux.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.quotientQuotientEquivQuotientAux
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.congr.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.congr.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.congr
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.mulEquivPiModRangePowMonoidHom.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.mulEquivPiModRangePowMonoidHom.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.mulEquivPiModRangePowMonoidHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.quotientKerEquivOfRightInverse.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientKerEquivOfRightInverse.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientKerEquivOfRightInverse
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.quotientKerEquivRange.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientKerEquivRange.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientKerEquivRange
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.quotientMapSubgroupOfOfLe.{u} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientMapSubgroupOfOfLe.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientMapSubgroupOfOfLe
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.quotientQuotientEquivQuotientAux.{u} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientQuotientEquivQuotientAux.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientQuotientEquivQuotientAux
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.quotientToInvariants.{w, u, v} : _root_.TauCetiBridges.From9a422c5.goal.Rep.quotientToInvariants.{w, u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.quotientToInvariants
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.Coinvariants.instAddCommGroup.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Representation.Coinvariants.instAddCommGroup.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.Coinvariants.instAddCommGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.quotientToInvariants_lift.{u_1, u_2, u_5} : _root_.TauCetiBridges.From9a422c5.goal.Representation.quotientToInvariants_lift.{u_1, u_2, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.quotientToInvariants_lift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ring.DirectLimit.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Ring.DirectLimit.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ring.DirectLimit
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ring.HasFiniteQuotients.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Ring.HasFiniteQuotients.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ring.HasFiniteQuotients
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSet.Truncated.HomotopyCategory.descOfTruncation.{u} : _root_.TauCetiBridges.From9a422c5.goal.SSet.Truncated.HomotopyCategory.descOfTruncation.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSet.Truncated.HomotopyCategory.descOfTruncation
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSet.coherentIso.hom.{u} : _root_.TauCetiBridges.From9a422c5.goal.SSet.coherentIso.hom.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSet.coherentIso.hom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SimplexCategory.sd.{u} : _root_.TauCetiBridges.From9a422c5.goal.SimplexCategory.sd.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SimplexCategory.sd
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.StandardEtalePair.Ring.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.StandardEtalePair.Ring.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.StandardEtalePair.Ring
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.addCommGroup.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.addCommGroup.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.addCommGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.addCommMonoid.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.addCommMonoid.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.addCommMonoid
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.distribMulAction'.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.distribMulAction'.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.distribMulAction'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.distribSMul'.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.distribSMul'.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.distribSMul'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.mulAction.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.mulAction.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.mulAction
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.algebra'.{u, u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.ULift.algebra'.{u, u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.algebra'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.commRing.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.commRing.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.commRing
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.divisionRing.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.divisionRing.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.divisionRing
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Valuation.onQuotVal.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Valuation.onQuotVal.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Valuation.onQuotVal
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.WittVector.fromPadicInt : _root_.TauCetiBridges.From9a422c5.goal.WittVector.fromPadicInt := by
  delta _root_.TauCetiBridges.From9a422c5.goal.WittVector.fromPadicInt
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.skyscraperPresheafStalkAdjunction.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.skyscraperPresheafStalkAdjunction.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.skyscraperPresheafStalkAdjunction
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.topologicalRingQuotientTopology.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.topologicalRingQuotientTopology.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.topologicalRingQuotientTopology
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddAction.selfEquivOrbitsQuotientProd.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.AddAction.selfEquivOrbitsQuotientProd.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddAction.selfEquivOrbitsQuotientProd
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddCircle.equivAddCircle.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AddCircle.equivAddCircle.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddCircle.equivAddCircle
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.instDecidableEq.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.instDecidableEq.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.instDecidableEq
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.instSMulAdjoinRoot.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.instSMulAdjoinRoot.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.instSMulAdjoinRoot
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Affine.Simplex.incenter.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Affine.Simplex.incenter.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Affine.Simplex.incenter
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Affine.Simplex.inradius.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Affine.Simplex.inradius.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Affine.Simplex.inradius
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgHom.ulift.{u₁, u₂, u₃, u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.AlgHom.ulift.{u₁, u₂, u₃, u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgHom.ulift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgebraicClosure.instSMulOfIsScalarTower.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.AlgebraicClosure.instSMulOfIsScalarTower.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgebraicClosure.instSMulOfIsScalarTower
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Bimod.AssociatorBimod.homAux.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.Bimod.AssociatorBimod.homAux.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Bimod.AssociatorBimod.homAux
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Bimod.AssociatorBimod.invAux.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.Bimod.AssociatorBimod.invAux.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Bimod.AssociatorBimod.invAux
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Bimod.leftUnitorBimod.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.Bimod.leftUnitorBimod.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Bimod.leftUnitorBimod
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Bimod.rightUnitorBimod.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.Bimod.rightUnitorBimod.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Bimod.rightUnitorBimod
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Bimod.whiskerLeft.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.Bimod.whiskerLeft.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Bimod.whiskerLeft
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Bimod.whiskerRight.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.Bimod.whiskerRight.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Bimod.whiskerRight
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.PreservesCoimageImageComparison.iso.{v₁, v₂, u₁, u₂} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.PreservesCoimageImageComparison.iso.{v₁, v₂, u₁, u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.PreservesCoimageImageComparison.iso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.cokernelSequenceCyclesEIso.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.cokernelSequenceCyclesEIso.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.cokernelSequenceCyclesEIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.opcyclesIso.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.opcyclesIso.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.opcyclesIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.shortComplexOpcyclesThreeδ₂Toδ₁.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.shortComplexOpcyclesThreeδ₂Toδ₁.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.shortComplexOpcyclesThreeδ₂Toδ₁
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.epiDesc.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.epiDesc.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.epiDesc
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.functorCategoryAbelian.{z, w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.functorCategoryAbelian.{z, w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.functorCategoryAbelian
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Nerve.cosk₂Iso.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Nerve.cosk₂Iso.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Nerve.cosk₂Iso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.Exact.isColimitImage.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.Exact.isColimitImage.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.Exact.isColimitImage
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.abLeftHomologyData.{u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.abLeftHomologyData.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.abLeftHomologyData
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.nerve.functorOfNerveMap.{u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerve.functorOfNerveMap.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerve.functorOfNerveMap
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CharacterModule.curry.{uR, uA, uB} : _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.curry.{uR, uA, uB} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.curry
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CharacterModule.dual.{uR, uA, uB} : _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.dual.{uR, uA, uB} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.dual
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CharacterModule.uncurry.{uR, uA, uB} : _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.uncurry.{uR, uA, uB} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.uncurry
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CochainComplex.HomComplex.CohomologyClass.homAddEquiv.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.homAddEquiv.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.homAddEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CochainComplex.HomComplex.CohomologyClass.instModule.{v, u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.instModule.{v, u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.instModule
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CochainComplex.HomComplex.CohomologyClass.toShiftedHom.{v, u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.toShiftedHom.{v, u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.toShiftedHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ContinuousMulEquiv.quotientKerEquivRange.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.ContinuousMulEquiv.quotientKerEquivRange.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ContinuousMulEquiv.quotientKerEquivRange
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CoxeterMatrix.reindexGroupEquiv.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CoxeterMatrix.reindexGroupEquiv.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CoxeterMatrix.reindexGroupEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CoxeterMatrix.simple.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.CoxeterMatrix.simple.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CoxeterMatrix.simple
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FGModuleCat.instAbelian.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.FGModuleCat.instAbelian.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FGModuleCat.instAbelian
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FGModuleRepr.instModuleRepr.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.FGModuleRepr.instModuleRepr.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FGModuleRepr.instModuleRepr
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FreeAddCommGroup.of.{u} : _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.of.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.of
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FreeCommGroup.of.{u} : _root_.TauCetiBridges.From9a422c5.goal.FreeCommGroup.of.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FreeCommGroup.of
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.HomologicalComplex.extendCyclesIso.{u_1, u_2, v_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.extendCyclesIso.{u_1, u_2, v_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.extendCyclesIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.HomologicalComplex.extendHomologyIso.{u_1, u_2, v_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.extendHomologyIso.{u_1, u_2, v_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.extendHomologyIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.HomologicalComplex.extendOpcyclesIso.{u_1, u_2, v_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.extendOpcyclesIso.{u_1, u_2, v_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.extendOpcyclesIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.ring.{u} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.ring.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.ring
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.ResidueField.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.ResidueField.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.ResidueField
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Int.quotientZMultiplesNatEquivZMod : _root_.TauCetiBridges.From9a422c5.goal.Int.quotientZMultiplesNatEquivZMod := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Int.quotientZMultiplesNatEquivZMod
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsArithFrobAt.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.IsArithFrobAt.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsArithFrobAt
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LieSubmodule.Quotient.addCommGroup.{u, v, w} : _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.addCommGroup.{u, v, w} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.addCommGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.ProjectiveSpecialLinearGroup.toPGL.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjectiveSpecialLinearGroup.toPGL.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjectiveSpecialLinearGroup.toPGL
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ModN.instModuleZMod.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.ModN.instModuleZMod.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ModN.instModuleZMod
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Module.Relations.instQuotient.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Module.Relations.instQuotient.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Module.Relations.instQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MulAction.selfEquivOrbitsQuotientProd.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.MulAction.selfEquivOrbitsQuotientProd.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MulAction.selfEquivOrbitsQuotientProd
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PadicAlgCl : _root_.TauCetiBridges.From9a422c5.goal.PadicAlgCl := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PadicAlgCl
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PresentedGroup.equivPresentedGroup.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.PresentedGroup.equivPresentedGroup.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PresentedGroup.equivPresentedGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PresentedGroup.toCoprod.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.PresentedGroup.toCoprod.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PresentedGroup.toCoprod
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Projectivization.instMulActionProjGenLinGroupForall.{u_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Projectivization.instMulActionProjGenLinGroupForall.{u_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Projectivization.instMulActionProjGenLinGroupForall
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.quotientBot.{u} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.quotientBot.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.quotientBot
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.quotientKerEquivOfSurjective.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.quotientKerEquivOfSurjective.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.quotientKerEquivOfSurjective
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientAddGroup.quotientQuotientEquivQuotient.{u} : _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.quotientQuotientEquivQuotient.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientAddGroup.quotientQuotientEquivQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.quotientBot.{u} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientBot.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientBot
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.quotientKerEquivOfSurjective.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientKerEquivOfSurjective.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientKerEquivOfSurjective
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuotientGroup.quotientQuotientEquivQuotient.{u} : _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientQuotientEquivQuotient.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuotientGroup.quotientQuotientEquivQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.quotientToInvariantsFunctor.{w, u, v} : _root_.TauCetiBridges.From9a422c5.goal.Rep.quotientToInvariantsFunctor.{w, u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.quotientToInvariantsFunctor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.Coinvariants.instModule.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Representation.Coinvariants.instModule.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.Coinvariants.instModule
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ring.instOneDirectLimit.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Ring.instOneDirectLimit.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ring.instOneDirectLimit
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ring.instZeroDirectLimit.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Ring.instZeroDirectLimit.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ring.instZeroDirectLimit
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSet.Truncated.HomotopyCategory.functorEquiv.{u} : _root_.TauCetiBridges.From9a422c5.goal.SSet.Truncated.HomotopyCategory.functorEquiv.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSet.Truncated.HomotopyCategory.functorEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSet.sd.{u} : _root_.TauCetiBridges.From9a422c5.goal.SSet.sd.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSet.sd
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.distribMulAction.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.distribMulAction.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.distribMulAction
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.distribSMul.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.distribSMul.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.distribSMul
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.module'.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.module'.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.module'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ULift.field.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.ULift.field.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ULift.field
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Units.ModPow.piEquiv.{u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Units.ModPow.piEquiv.{u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Units.ModPow.piEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.WeierstrassCurve.Affine.CoordinateRing.{r} : _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.CoordinateRing.{r} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.CoordinateRing
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.WittVector.equiv : _root_.TauCetiBridges.From9a422c5.goal.WittVector.equiv := by
  delta _root_.TauCetiBridges.From9a422c5.goal.WittVector.equiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupCohomology.HInfRes.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.HInfRes.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.HInfRes
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.stalkSkyscraperSheafAdjunction.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.stalkSkyscraperSheafAdjunction.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.stalkSkyscraperSheafAdjunction
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Bimod.AssociatorBimod.hom.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.Bimod.AssociatorBimod.hom.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Bimod.AssociatorBimod.hom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Bimod.AssociatorBimod.inv.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.Bimod.AssociatorBimod.inv.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Bimod.AssociatorBimod.inv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.descE.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.descE.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.descE
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.ιE.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.ιE.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.ιE
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.abCyclesIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.abCyclesIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.abCyclesIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.abelianOfAdjunction.{v₁, v₂, u₁, u₂} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.abelianOfAdjunction.{v₁, v₂, u₁, u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.abelianOfAdjunction
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.nerve.fullyFaithfulNerveFunctor₂.{u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerve.fullyFaithfulNerveFunctor₂.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerve.fullyFaithfulNerveFunctor₂
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CharacterModule.congr.{uR, uA, uB} : _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.congr.{uR, uA, uB} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.congr
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CharacterModule.homEquiv.{uR, uA, uB} : _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.homEquiv.{uR, uA, uB} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.homEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CochainComplex.HomComplex.CohomologyClass.mkLinearMap.{v, u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.mkLinearMap.{v, u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.mkLinearMap
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CochainComplex.HomComplex.CohomologyClass.toSmallShiftedHom.{w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.toSmallShiftedHom.{w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.toSmallShiftedHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Finsupp.toFreeAddCommGroup.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Finsupp.toFreeAddCommGroup.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Finsupp.toFreeAddCommGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FreeAddCommGroup.lift.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.lift.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.lift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FreeCommGroup.lift.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.FreeCommGroup.lift.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FreeCommGroup.lift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Group.Abelianization.equivOfComm.{u_3} : _root_.TauCetiBridges.From9a422c5.goal.Group.Abelianization.equivOfComm.{u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Group.Abelianization.equivOfComm
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Group.Abelianization.map.{u_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Group.Abelianization.map.{u_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Group.Abelianization.map
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.GrpCat.abelianize.{u} : _root_.TauCetiBridges.From9a422c5.goal.GrpCat.abelianize.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.GrpCat.abelianize
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.instRingQuotient.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.instRingQuotient.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.instRingQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.lift.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.lift.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.lift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.mk.{u} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.mk.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.mk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.semiring.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.semiring.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.semiring
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Int.quotientZMultiplesEquivZMod : _root_.TauCetiBridges.From9a422c5.goal.Int.quotientZMultiplesEquivZMod := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Int.quotientZMultiplesEquivZMod
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LieSubmodule.Quotient.lieQuotientLieRing.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.lieQuotientLieRing.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.lieQuotientLieRing
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LieSubmodule.Quotient.module'.{u, v, w, u_1} : _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.module'.{u, v, w, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.module'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.ProjectiveSpecialLinearGroup.isoPSLOfAlgClosedOfNonempty.{u_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjectiveSpecialLinearGroup.isoPSLOfAlgClosedOfNonempty.{u_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjectiveSpecialLinearGroup.isoPSLOfAlgClosedOfNonempty
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.instLieRingToLieAlgebra.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.instLieRingToLieAlgebra.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.instLieRingToLieAlgebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ModN.liftEquiv'.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.ModN.liftEquiv'.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ModN.liftEquiv'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PresentedGroup.coprodPresentations.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.PresentedGroup.coprodPresentations.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PresentedGroup.coprodPresentations
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ring.instAddCommMonoidDirectLimit.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Ring.instAddCommMonoidDirectLimit.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ring.instAddCommMonoidDirectLimit
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSet.Truncated.nerve₂Adj.{u} : _root_.TauCetiBridges.From9a422c5.goal.SSet.Truncated.nerve₂Adj.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSet.Truncated.nerve₂Adj
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SSet.stdSimplex.sdIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.SSet.stdSimplex.sdIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SSet.stdSimplex.sdIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.module.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.module.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.module
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupCohomology.infNatTrans.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.infNatTrans.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.infNatTrans
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.zmodAddEquivOfGenerator.{u_2} : _root_.TauCetiBridges.From9a422c5.goal.zmodAddEquivOfGenerator.{u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.zmodAddEquivOfGenerator
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Bimod.associatorBimod.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.Bimod.associatorBimod.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Bimod.associatorBimod
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.d.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.d.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.d
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.kernelSequenceE.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.kernelSequenceE.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.kernelSequenceE
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.kernelSequenceOpcyclesE.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.kernelSequenceOpcyclesE.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.kernelSequenceOpcyclesE
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.cyclesMk.{w, v, u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.cyclesMk.{w, v, u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.cyclesMk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.abelianOfEquivalence.{v₁, v₂, u₁, u₂} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.abelianOfEquivalence.{v₁, v₂, u₁, u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.abelianOfEquivalence
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.nerveAdjunction.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerveAdjunction.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerveAdjunction
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.sheafIsAbelian.{w', w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.sheafIsAbelian.{w', w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.sheafIsAbelian
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CochainComplex.HomComplex.CohomologyClass.equivOfIsKInjective.{w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.equivOfIsKInjective.{w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.equivOfIsKInjective
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CochainComplex.HomComplex.CohomologyClass.equivOfIsKProjective.{w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.equivOfIsKProjective.{w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.CohomologyClass.equivOfIsKProjective
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CochainComplex.HomComplex.linearLeftHomologyData'.{v, u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.linearLeftHomologyData'.{v, u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.linearLeftHomologyData'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FreeAddCommGroup.freeAddCommGroupEquivAdditive.{u} : _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.freeAddCommGroupEquivAdditive.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.freeAddCommGroupEquivAdditive
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FreeAddCommGroup.map.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.map.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.map
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FreeAddCommGroup.toFinsupp.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.toFinsupp.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.toFinsupp
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Pure.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Pure.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Pure
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.algebra.{u_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.algebra.{u_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.algebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.commSemiring.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.commSemiring.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.commSemiring
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.factor.{u} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.factor.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.factor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.groupWithZero.{u_3} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.groupWithZero.{u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.groupWithZero
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.quotientMap.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotientMap.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotientMap
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LieSubmodule.Quotient.module.{u, v, w} : _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.module.{u, v, w} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.module
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.ProjectiveSpecialLinearGroup.isoPSLOfAlgClosed.{u_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjectiveSpecialLinearGroup.isoPSLOfAlgClosed.{u_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.ProjectiveSpecialLinearGroup.isoPSLOfAlgClosed
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.MulEquiv.abelianizationCongr.{u_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.MulEquiv.abelianizationCongr.{u_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.MulEquiv.abelianizationCongr
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PreTilt.{u₂} : _root_.TauCetiBridges.From9a422c5.goal.PreTilt.{u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PreTilt
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ring.instDirectLimit.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Ring.instDirectLimit.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ring.instDirectLimit
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.RingHom.kerLift.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.RingHom.kerLift.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.RingHom.kerLift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SheafOfModules.instAbelian.{v, v', u, u'} : _root_.TauCetiBridges.From9a422c5.goal.SheafOfModules.instAbelian.{v, v', u, u'} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SheafOfModules.instAbelian
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.StandardEtalePair.X.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.StandardEtalePair.X.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.StandardEtalePair.X
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.CoFG.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.CoFG.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.CoFG
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.restrictScalarsEquiv.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.restrictScalarsEquiv.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.restrictScalarsEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.liftQ.{u_1, u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.liftQ.{u_1, u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.liftQ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.mkQ.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.mkQ.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.mkQ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.quotEquivOfEq.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotEquivOfEq.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotEquivOfEq
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Valuation.onQuot.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Valuation.onQuot.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Valuation.onQuot
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.zmodAddCyclicAddEquiv.{u_2} : _root_.TauCetiBridges.From9a422c5.goal.zmodAddCyclicAddEquiv.{u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.zmodAddCyclicAddEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.zmodMulEquivOfGenerator.{u_2} : _root_.TauCetiBridges.From9a422c5.goal.zmodMulEquivOfGenerator.{u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.zmodMulEquivOfGenerator
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Action.instAbelian.{v_1, u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Action.instAbelian.{v_1, u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Action.instAbelian
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddCommGrpCat.free.{u} : _root_.TauCetiBridges.From9a422c5.goal.AddCommGrpCat.free.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddCommGrpCat.free
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.instCommRing.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.instCommRing.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.instCommRing
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgebraicClosure.instCommRing.{u} : _root_.TauCetiBridges.From9a422c5.goal.AlgebraicClosure.instCommRing.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgebraicClosure.instCommRing
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Bimod.monBicategory.{v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.Bimod.monBicategory.{v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Bimod.monBicategory
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.SpectralSequence.pageD.{v_1, u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.pageD.{v_1, u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.pageD
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.dCokernelSequence.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.dCokernelSequence.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.dCokernelSequence
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.dKernelSequence.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.dKernelSequence.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.dKernelSequence
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.kernelSequenceOpcyclesEIso.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.kernelSequenceOpcyclesEIso.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.kernelSequenceOpcyclesEIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.InjectiveResolution.extEquivCohomologyClass.{w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.InjectiveResolution.extEquivCohomologyClass.{w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.InjectiveResolution.extEquivCohomologyClass
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ProjectiveResolution.extEquivCohomologyClass.{w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ProjectiveResolution.extEquivCohomologyClass.{w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ProjectiveResolution.extEquivCohomologyClass
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Sheaf.H.{w', w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Sheaf.H.{w', w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Sheaf.H
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.nerveFunctorCompHoFunctorIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerveFunctorCompHoFunctorIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.nerveFunctorCompHoFunctorIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ChainComplex.linearYonedaObjHomologyIso.{v, u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.ChainComplex.linearYonedaObjHomologyIso.{v, u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ChainComplex.linearYonedaObjHomologyIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CochainComplex.HomComplex.linearLeftHomologyData.{v, u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.linearLeftHomologyData.{v, u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.linearLeftHomologyData
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FreeAddCommGroup.coeff.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.coeff.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.coeff
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FreeAddCommGroup.equivFinsupp.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.equivFinsupp.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.equivFinsupp
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FreeAddCommGroup.support.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.support.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.support
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Function.Exact.linearEquivOfSurjective.{u_1, u_2, u_4, u_6} : _root_.TauCetiBridges.From9a422c5.goal.Function.Exact.linearEquivOfSurjective.{u_1, u_2, u_4, u_6} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Function.Exact.linearEquivOfSurjective
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.HomologicalComplex.cyclesMk.{v, u, u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.cyclesMk.{v, u, u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.cyclesMk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.algebraQuotientOfLEComap.{u_3, u_5} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.algebraQuotientOfLEComap.{u_3, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.algebraQuotientOfLEComap
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.commRing.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.commRing.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.commRing
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.divisionRing.{u_3} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.divisionRing.{u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.divisionRing
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.factorₐ.{u_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.factorₐ.{u_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.factorₐ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.liftₐ.{u_1, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.liftₐ.{u_1, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.liftₐ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.mkₐ.{u_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.mkₐ.{u_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.mkₐ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.instAlgebraQuotient.{u_1, u_5} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.instAlgebraQuotient.{u_1, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.instAlgebraQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.quotEquivOfEq.{u} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotEquivOfEq.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotEquivOfEq
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.quotientEquiv.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotientEquiv.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotientEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.quotientMapₐ.{u_1, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotientMapₐ.{u_1, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotientMapₐ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsLocalRing.instCommRingResidueField.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.instCommRingResidueField.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.instCommRingResidueField
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LieSubmodule.Quotient.lieQuotientLieAlgebra.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.lieQuotientLieAlgebra.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.lieQuotientLieAlgebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LinearMap.liftQ₂.{u_1, u_2, u_3, u_4, u_5, u_6, u_7} : _root_.TauCetiBridges.From9a422c5.goal.LinearMap.liftQ₂.{u_1, u_2, u_3, u_4, u_5, u_6, u_7} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LinearMap.liftQ₂
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LinearMap.quotKerEquivRange.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.LinearMap.quotKerEquivRange.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LinearMap.quotKerEquivRange
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Matrix.instLieAlgebraToLieAlgebra.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Matrix.instLieAlgebraToLieAlgebra.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Matrix.instLieAlgebraToLieAlgebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ModN.basis.{u_1, u_4} : _root_.TauCetiBridges.From9a422c5.goal.ModN.basis.{u_1, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ModN.basis
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ModN.mkQ.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.ModN.mkQ.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ModN.mkQ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Module.Grassmannian.baseChangeMkQ.{u, v, w} : _root_.TauCetiBridges.From9a422c5.goal.Module.Grassmannian.baseChangeMkQ.{u, v, w} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Module.Grassmannian.baseChangeMkQ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Module.IsTorsionBySet.module.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Module.IsTorsionBySet.module.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Module.IsTorsionBySet.module
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Module.Relations.Solution.fromQuotient.{w₀, w₁, v, u} : _root_.TauCetiBridges.From9a422c5.goal.Module.Relations.Solution.fromQuotient.{w₀, w₁, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Module.Relations.Solution.fromQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Module.Relations.toQuotient.{w₀, w₁, u} : _root_.TauCetiBridges.From9a422c5.goal.Module.Relations.toQuotient.{w₀, w₁, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Module.Relations.toQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ModuleCat.cokernelCocone.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.ModuleCat.cokernelCocone.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ModuleCat.cokernelCocone
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.Coinvariants.lift.{u_1, u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Representation.Coinvariants.lift.{u_1, u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.Coinvariants.lift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.Coinvariants.mk.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Representation.Coinvariants.mk.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.Coinvariants.mk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ring.instCommRingDirectLimit.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Ring.instCommRingDirectLimit.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ring.instCommRingDirectLimit
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.RingHom.quotientKerEquivOfRightInverse.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.RingHom.quotientKerEquivOfRightInverse.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.RingHom.quotientKerEquivOfRightInverse
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.StandardEtalePair.instCommRingRing.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.StandardEtalePair.instCommRingRing.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.StandardEtalePair.instCommRingRing
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.dualCopairing.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.dualCopairing.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.dualCopairing
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.liftQL.{u_1, u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.liftQL.{u_1, u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.liftQL
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.liftQSpanSingleton.{u_1, u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.liftQSpanSingleton.{u_1, u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.liftQSpanSingleton
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.mapQ.{u_1, u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.mapQ.{u_1, u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.mapQ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.mkQL.{u_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.mkQL.{u_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.mkQL
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.quotEquivOfEqBot.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotEquivOfEqBot.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotEquivOfEqBot
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.quotientEquivOfIsCompl.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotientEquivOfIsCompl.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotientEquivOfIsCompl
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.quotientPiLift.{u_1, u_2, u_3, u_5} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotientPiLift.{u_1, u_2, u_3, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotientPiLift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.addEquivOfAddCyclicCardEq.{u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.addEquivOfAddCyclicCardEq.{u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.addEquivOfAddCyclicCardEq
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.lTensor.inverse_of_rightInverse.{u_1, u_2, u_3, u_4, u_5} : _root_.TauCetiBridges.From9a422c5.goal.lTensor.inverse_of_rightInverse.{u_1, u_2, u_3, u_4, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.lTensor.inverse_of_rightInverse
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.lTensor.toFun.{u_1, u_2, u_3, u_4, u_5} : _root_.TauCetiBridges.From9a422c5.goal.lTensor.toFun.{u_1, u_2, u_3, u_4, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.lTensor.toFun
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.rTensor.inverse_of_rightInverse.{u_1, u_2, u_3, u_4, u_5} : _root_.TauCetiBridges.From9a422c5.goal.rTensor.inverse_of_rightInverse.{u_1, u_2, u_3, u_4, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.rTensor.inverse_of_rightInverse
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.rTensor.toFun.{u_1, u_2, u_3, u_4, u_5} : _root_.TauCetiBridges.From9a422c5.goal.rTensor.toFun.{u_1, u_2, u_3, u_4, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.rTensor.toFun
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.zmodCyclicMulEquiv.{u_2} : _root_.TauCetiBridges.From9a422c5.goal.zmodCyclicMulEquiv.{u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.zmodCyclicMulEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AddCommGrpCat.adj.{u} : _root_.TauCetiBridges.From9a422c5.goal.AddCommGrpCat.adj.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AddCommGrpCat.adj
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.instAlgebra.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.instAlgebra.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.instAlgebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.instDistribMulActionOfIsScalarTower.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.instDistribMulActionOfIsScalarTower.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.instDistribMulActionOfIsScalarTower
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.instDistribSMulOfIsScalarTower.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.instDistribSMulOfIsScalarTower.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.instDistribSMulOfIsScalarTower
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.instGroupWithZero.{u_5} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.instGroupWithZero.{u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.instGroupWithZero
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.lift.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.lift.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.lift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.mk.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.mk.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.mk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgebraicClosure.instAlgebra.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.AlgebraicClosure.instAlgebra.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgebraicClosure.instAlgebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.SpectralSequence.page.{v_1, u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.page.{v_1, u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.page
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.liftE.{v_1, u_1, v_2, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.liftE.{v_1, u_1, v_2, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.liftE
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.GrothendieckTopology.MayerVietorisSquare.shortComplex.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.GrothendieckTopology.MayerVietorisSquare.shortComplex.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.GrothendieckTopology.MayerVietorisSquare.shortComplex
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.InjectiveResolution.extMk.{w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.InjectiveResolution.extMk.{w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.InjectiveResolution.extMk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ProjectiveResolution.extAddEquivCohomologyClass.{w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ProjectiveResolution.extAddEquivCohomologyClass.{w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ProjectiveResolution.extAddEquivCohomologyClass
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ProjectiveResolution.extMk.{w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ProjectiveResolution.extMk.{w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ProjectiveResolution.extMk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Sheaf.H.equiv₀.{w', w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Sheaf.H.equiv₀.{w', w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Sheaf.H.equiv₀
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Sheaf.H.map.{w', w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Sheaf.H.map.{w', w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Sheaf.H.map
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Sheaf.H.δ.{w', w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Sheaf.H.δ.{w', w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Sheaf.H.δ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Sheaf.cohomologyPresheafFunctor.{w', v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Sheaf.cohomologyPresheafFunctor.{w', v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Sheaf.cohomologyPresheafFunctor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CharacterModule.intSpanEquivQuotAddOrderOf.{uA} : _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.intSpanEquivQuotAddOrderOf.{uA} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.intSpanEquivQuotAddOrderOf
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CochainComplex.HomComplex.homologyLinearEquiv.{v, u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.homologyLinearEquiv.{v, u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CochainComplex.HomComplex.homologyLinearEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FreeAddCommGroup.basis.{u_5} : _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.basis.{u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FreeAddCommGroup.basis
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.algebraQuotientMapQuotient.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.algebraQuotientMapQuotient.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.algebraQuotientMapQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Quotient.field.{u_4} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.field.{u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Quotient.field
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.kerLiftAlg.{u_1, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.kerLiftAlg.{u_1, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.kerLiftAlg
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.quotTorsionOfEquivSpanSingleton.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotTorsionOfEquivSpanSingleton.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotTorsionOfEquivSpanSingleton
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.quotientEquivAlg.{u_1, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotientEquivAlg.{u_1, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotientEquivAlg
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Int.quotientSpanNatEquivZMod : _root_.TauCetiBridges.From9a422c5.goal.Int.quotientSpanNatEquivZMod := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Int.quotientSpanNatEquivZMod
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsCyclic.mulAutMulEquiv.{u_2} : _root_.TauCetiBridges.From9a422c5.goal.IsCyclic.mulAutMulEquiv.{u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsCyclic.mulAutMulEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsLocalRing.ResidueField.field.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.field.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.field
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LieIdeal.mkQ.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.LieIdeal.mkQ.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LieIdeal.mkQ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LinearMap.IsRefl.liftQ₂.{u_1, u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.LinearMap.IsRefl.liftQ₂.{u_1, u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LinearMap.IsRefl.liftQ₂
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LinearMap.compLeftInverse.{u_1, u_2, u_3, u_4, u_5} : _root_.TauCetiBridges.From9a422c5.goal.LinearMap.compLeftInverse.{u_1, u_2, u_3, u_4, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LinearMap.compLeftInverse
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LinearMap.quotKerEquivOfSurjective.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.LinearMap.quotKerEquivOfSurjective.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LinearMap.quotKerEquivOfSurjective
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Module.IsTorsionBy.module.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Module.IsTorsionBy.module.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Module.IsTorsionBy.module
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Module.Relations.Solution.IsPresentation.{w₀, w₁, v, u} : _root_.TauCetiBridges.From9a422c5.goal.Module.Relations.Solution.IsPresentation.{w₀, w₁, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Module.Relations.Solution.IsPresentation
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ModuleCat.cokernelIsColimit.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.ModuleCat.cokernelIsColimit.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ModuleCat.cokernelIsColimit
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PreTilt.instCommRing.{u₂} : _root_.TauCetiBridges.From9a422c5.goal.PreTilt.instCommRing.{u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PreTilt.instCommRing
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.QuadraticMap.lift.{u_1, u_2, u_4} : _root_.TauCetiBridges.From9a422c5.goal.QuadraticMap.lift.{u_1, u_2, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.QuadraticMap.lift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.instAbelian.{w, u, v} : _root_.TauCetiBridges.From9a422c5.goal.Rep.instAbelian.{w, u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.instAbelian
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.Coinvariants.map.{u_1, u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Representation.Coinvariants.map.{u_1, u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.Coinvariants.map
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.IndV.mk.{u_1, u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Representation.IndV.mk.{u_1, u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.IndV.mk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.coinvariantsToFinsupp.{u_6, u_7, u_8, u_9} : _root_.TauCetiBridges.From9a422c5.goal.Representation.coinvariantsToFinsupp.{u_6, u_7, u_8, u_9} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.coinvariantsToFinsupp
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.finsuppToCoinvariants.{u_6, u_7, u_8, u_9} : _root_.TauCetiBridges.From9a422c5.goal.Representation.finsuppToCoinvariants.{u_6, u_7, u_8, u_9} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.finsuppToCoinvariants
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.ofCoinvariantsTprodLeftRegular.{u_6, u_7, u_8} : _root_.TauCetiBridges.From9a422c5.goal.Representation.ofCoinvariantsTprodLeftRegular.{u_6, u_7, u_8} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.ofCoinvariantsTprodLeftRegular
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.quotient.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Representation.quotient.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.quotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ring.DirectLimit.lift.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Ring.DirectLimit.lift.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ring.DirectLimit.lift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ring.DirectLimit.of.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Ring.DirectLimit.of.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ring.DirectLimit.of
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.RingEquiv.quotientBot.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.RingEquiv.quotientBot.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.RingEquiv.quotientBot
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.RingHom.quotientKerEquivOfSurjective.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.RingHom.quotientKerEquivOfSurjective.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.RingHom.quotientKerEquivOfSurjective
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.StandardEtalePair.instAlgebraRing.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.StandardEtalePair.instAlgebraRing.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.StandardEtalePair.instAlgebraRing
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.Quotient.equiv.{u_1, u_5, u_6, u_7} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.equiv.{u_1, u_5, u_6, u_7} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.Quotient.equiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.dualQuotEquivDualAnnihilator.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.dualQuotEquivDualAnnihilator.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.dualQuotEquivDualAnnihilator
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.factor.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.factor.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.factor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.instModuleQuotientIdealSubtypeMemTorsionBySetCoe.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.instModuleQuotientIdealSubtypeMemTorsionBySetCoe.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.instModuleQuotientIdealSubtypeMemTorsionBySetCoe
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.instModuleQuotientTorsionBy.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.instModuleQuotientTorsionBy.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.instModuleQuotientTorsionBy
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.mapQLinear.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.mapQLinear.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.mapQLinear
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.piQuotientLift.{u_1, u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.piQuotientLift.{u_1, u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.piQuotientLift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.quotientPi_aux.toFun.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotientPi_aux.toFun.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotientPi_aux.toFun
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.quotientQuotientEquivQuotientAux.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotientQuotientEquivQuotientAux.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotientQuotientEquivQuotientAux
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.toLocalizedQuotient'.{u_5, u_6, u_7, u_8} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.toLocalizedQuotient'.{u_5, u_6, u_7, u_8} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.toLocalizedQuotient'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.WeierstrassCurve.Affine.FunctionField.{r} : _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.FunctionField.{r} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.FunctionField
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.lTensor.linearEquiv_of_rightInverse.{u_1, u_2, u_3, u_4, u_5} : _root_.TauCetiBridges.From9a422c5.goal.lTensor.linearEquiv_of_rightInverse.{u_1, u_2, u_3, u_4, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.lTensor.linearEquiv_of_rightInverse
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.mulEquivOfCyclicCardEq.{u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.mulEquivOfCyclicCardEq.{u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.mulEquivOfCyclicCardEq
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.rTensor.linearEquiv_of_rightInverse.{u_1, u_2, u_3, u_4, u_5} : _root_.TauCetiBridges.From9a422c5.goal.rTensor.linearEquiv_of_rightInverse.{u_1, u_2, u_3, u_4, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.rTensor.linearEquiv_of_rightInverse
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.mkₐ.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.mkₐ.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.mkₐ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.modByMonicHom.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.modByMonicHom.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.modByMonicHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.of.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.of.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.of
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.ofAlgHom.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.ofAlgHom.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.ofAlgHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.root.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.root.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.root
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgEquiv.quotientBot.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.AlgEquiv.quotientBot.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgEquiv.quotientBot
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgebraicClosure.instGroupWithZero.{u} : _root_.TauCetiBridges.From9a422c5.goal.AlgebraicClosure.instGroupWithZero.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgebraicClosure.instGroupWithZero
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.SpectralSequence.HomologyData.cc.{v_1, u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.HomologyData.cc.{v_1, u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.HomologyData.cc
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.SpectralSequence.HomologyData.ccSc.{v_1, u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.HomologyData.ccSc.{v_1, u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.HomologyData.ccSc
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.SpectralSequence.HomologyData.kf.{v_1, u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.HomologyData.kf.{v_1, u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.HomologyData.kf
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.SpectralSequence.HomologyData.kfSc.{v_1, u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.HomologyData.kfSc.{v_1, u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.HomologyData.kfSc
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ProjectiveResolution.extLinearEquivCohomologyClass.{w, v, u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ProjectiveResolution.extLinearEquivCohomologyClass.{w, v, u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ProjectiveResolution.extLinearEquivCohomologyClass
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Sheaf.cohomologyPresheaf.{w', v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Sheaf.cohomologyPresheaf.{w', v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Sheaf.cohomologyPresheaf
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Sheaf.functorH.{w', w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Sheaf.functorH.{w', w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Sheaf.functorH
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.moduleCatLeftHomologyData.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.moduleCatLeftHomologyData.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.moduleCatLeftHomologyData
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CharacterModule.ofSpanSingleton.{uA} : _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.ofSpanSingleton.{uA} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CharacterModule.ofSpanSingleton
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FGModuleRepr.ofFinite.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.FGModuleRepr.ofFinite.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FGModuleRepr.ofFinite
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.quotientEquivAlgOfEq.{u_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotientEquivAlgOfEq.{u_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotientEquivAlgOfEq
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.quotientKerAlgEquivOfRightInverse.{u_1, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotientKerAlgEquivOfRightInverse.{u_1, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotientKerAlgEquivOfRightInverse
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Int.quotientSpanEquivZMod : _root_.TauCetiBridges.From9a422c5.goal.Int.quotientSpanEquivZMod := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Int.quotientSpanEquivZMod
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsLocalRing.ResidueField.algebra.{u_1, u_4} : _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.algebra.{u_1, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.algebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsLocalRing.ResidueField.lift.{u_4, u_5} : _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.lift.{u_4, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.lift
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsLocalRing.ResidueField.map.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.map.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.map
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsLocalRing.residue.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.residue.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.residue
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LieSubmodule.Quotient.actionAsEndoMap.{u, v, w} : _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.actionAsEndoMap.{u, v, w} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.actionAsEndoMap
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LinearMap.liftOfSurjective.{u_1, u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.LinearMap.liftOfSurjective.{u_1, u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LinearMap.liftOfSurjective
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ModuleCat.cokernelIsoRangeQuotient.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.ModuleCat.cokernelIsoRangeQuotient.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ModuleCat.cokernelIsoRangeQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ModuleCat.isColimitCokernelCofork.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.ModuleCat.isColimitCokernelCofork.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ModuleCat.isColimitCokernelCofork
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PadicInt.residueField : _root_.TauCetiBridges.From9a422c5.goal.PadicInt.residueField := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PadicInt.residueField
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PreTilt.coeff.{u₂} : _root_.TauCetiBridges.From9a422c5.goal.PreTilt.coeff.{u₂} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PreTilt.coeff
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.FiniteCyclicGroup.homResolutionIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.homResolutionIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.homResolutionIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.coinvariantsFunctor.{w, u, v} : _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsFunctor.{w, u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsFunctor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.quotient.{u, v, u_1} : _root_.TauCetiBridges.From9a422c5.goal.Rep.quotient.{u, v, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.quotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.coinvariantsFinsuppLEquiv.{u_6, u_7, u_8, u_9} : _root_.TauCetiBridges.From9a422c5.goal.Representation.coinvariantsFinsuppLEquiv.{u_6, u_7, u_8, u_9} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.coinvariantsFinsuppLEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.coinvariantsTprodLeftRegularLEquiv.{u_6, u_7, u_8} : _root_.TauCetiBridges.From9a422c5.goal.Representation.coinvariantsTprodLeftRegularLEquiv.{u_6, u_7, u_8} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.coinvariantsTprodLeftRegularLEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.ind.{u_1, u_2, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Representation.ind.{u_1, u_2, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.ind
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.toCoinvariants.{u_6, u_7, u_8} : _root_.TauCetiBridges.From9a422c5.goal.Representation.toCoinvariants.{u_6, u_7, u_8} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.toCoinvariants
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ring.DirectLimit.map.{u_1, u_2, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Ring.DirectLimit.map.{u_1, u_2, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ring.DirectLimit.map
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.RingHom.quotientKerEquivRange.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.RingHom.quotientKerEquivRange.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.RingHom.quotientKerEquivRange
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.instModuleQuotientIdealSpanSingletonSetSubtypeMemTorsionBy.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.instModuleQuotientIdealSpanSingletonSetSubtypeMemTorsionBy.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.instModuleQuotientIdealSpanSingletonSetSubtypeMemTorsionBy
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.quotientPi_aux.invFun.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotientPi_aux.invFun.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotientPi_aux.invFun
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.quotientQuotientEquivQuotient.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotientQuotientEquivQuotient.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotientQuotientEquivQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.toLocalizedQuotient.{u_5, u_7} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.toLocalizedQuotient.{u_5, u_7} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.toLocalizedQuotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subrepresentation.quotient.{u_5, u_6, u_7} : _root_.TauCetiBridges.From9a422c5.goal.Subrepresentation.quotient.{u_5, u_6, u_7} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subrepresentation.quotient
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Subspace.quotAnnihilatorEquiv.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Subspace.quotAnnihilatorEquiv.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Subspace.quotAnnihilatorEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ValuationSubring.unitGroupToResidueFieldUnits.{u} : _root_.TauCetiBridges.From9a422c5.goal.ValuationSubring.unitGroupToResidueFieldUnits.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ValuationSubring.unitGroupToResidueFieldUnits
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.WeierstrassCurve.Affine.CoordinateRing.instAlgebra.{r} : _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.CoordinateRing.instAlgebra.{r} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.CoordinateRing.instAlgebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.WeierstrassCurve.Affine.CoordinateRing.instAlgebraPolynomial.{r} : _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.CoordinateRing.instAlgebraPolynomial.{r} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.CoordinateRing.instAlgebraPolynomial
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.WeierstrassCurve.Affine.CoordinateRing.mk.{r} : _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.CoordinateRing.mk.{r} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.CoordinateRing.mk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.WittVector.quotientPEquiv.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.WittVector.quotientPEquiv.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.WittVector.quotientPEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupCohomology.inhomogeneousCochainsIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.inhomogeneousCochainsIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.inhomogeneousCochainsIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupCohomology.linearYonedaObjResProjectiveResolutionIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.linearYonedaObjResProjectiveResolutionIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.linearYonedaObjResProjectiveResolutionIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.lTensor.equiv.{u_1, u_2, u_3, u_4, u_5} : _root_.TauCetiBridges.From9a422c5.goal.lTensor.equiv.{u_1, u_2, u_3, u_4, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.lTensor.equiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.localCohomology.ringModIdeals.{u, v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.localCohomology.ringModIdeals.{u, v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.localCohomology.ringModIdeals
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.mulEquivOfPrimeCardEq.{u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.mulEquivOfPrimeCardEq.{u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.mulEquivOfPrimeCardEq
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.rTensor.equiv.{u_1, u_2, u_3, u_4, u_5} : _root_.TauCetiBridges.From9a422c5.goal.rTensor.equiv.{u_1, u_2, u_3, u_4, u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.rTensor.equiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.instField.{u_5} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.instField.{u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.instField
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.liftAlgHom.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.liftAlgHom.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.liftAlgHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.map.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.map.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.map
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.powerBasisAux.{u_5} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.powerBasisAux.{u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.powerBasisAux
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.powerBasisAux'.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.powerBasisAux'.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.powerBasisAux'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgebraicClosure.instField.{u} : _root_.TauCetiBridges.From9a422c5.goal.AlgebraicClosure.instField.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgebraicClosure.instField
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.SpectralSequence.HomologyData.isColimitCc.{v_1, u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.HomologyData.isColimitCc.{v_1, u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.HomologyData.isColimitCc
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.SpectralSequence.HomologyData.isLimitKf.{v_1, u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.HomologyData.isLimitKf.{v_1, u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.HomologyData.isLimitKf
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ProjectiveResolution.extIsoHomologyLinearYonedaObj.{v, u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ProjectiveResolution.extIsoHomologyLinearYonedaObj.{v, u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ProjectiveResolution.extIsoHomologyLinearYonedaObj
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Sheaf.H'.{w', v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Sheaf.H'.{w', v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Sheaf.H'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.moduleCatCyclesIso.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.moduleCatCyclesIso.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.moduleCatCyclesIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.moduleCatHomologyIso.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.moduleCatHomologyIso.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.moduleCatHomologyIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.ShortComplex.moduleCatOpcyclesIso.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.moduleCatOpcyclesIso.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.ShortComplex.moduleCatOpcyclesIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.FGModuleRepr.ofFiniteEquiv.{v, u} : _root_.TauCetiBridges.From9a422c5.goal.FGModuleRepr.ofFiniteEquiv.{v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.FGModuleRepr.ofFiniteEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.ResidueField.map.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.ResidueField.map.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.ResidueField.map
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.quotientKerAlgEquivOfSurjective.{u_1, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotientKerAlgEquivOfSurjective.{u_1, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotientKerAlgEquivOfSurjective
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsLocalRing.ResidueField.mapAlgHom.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.mapAlgHom.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.mapAlgHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsLocalRing.ResidueField.mapEquiv.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.mapEquiv.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.mapEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsLocalRing.instModuleResidueFieldOfAlgebra.{u_1, u_4} : _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.instModuleResidueFieldOfAlgebra.{u_1, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.instModuleResidueFieldOfAlgebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LieSubmodule.Quotient.actionAsEndoMapBracket.{u, v, w} : _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.actionAsEndoMapBracket.{u, v, w} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.actionAsEndoMapBracket
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.quotientSpanXSubCAlgEquiv.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.quotientSpanXSubCAlgEquiv.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.quotientSpanXSubCAlgEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.coinvariantsMk.{u, v, u_1} : _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsMk.{u, v, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsMk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.coinvariantsTensor.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsTensor.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsTensor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.coinvariantsTensorFreeToFinsupp.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsTensorFreeToFinsupp.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsTensorFreeToFinsupp
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.desc.{w, u, v} : _root_.TauCetiBridges.From9a422c5.goal.Rep.desc.{w, u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.desc
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.finsuppToCoinvariantsTensorFree.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.finsuppToCoinvariantsTensorFree.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.finsuppToCoinvariantsTensorFree
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.ind.{w, u, v, v'} : _root_.TauCetiBridges.From9a422c5.goal.Rep.ind.{w, u, v, v'} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.ind
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.mkQ.{u, v, u_1} : _root_.TauCetiBridges.From9a422c5.goal.Rep.mkQ.{u, v, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.mkQ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.toCoinvariants.{w, u, v} : _root_.TauCetiBridges.From9a422c5.goal.Rep.toCoinvariants.{w, u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.toCoinvariants
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Representation.toCoinvariantsMkQ.{u_6, u_7, u_8} : _root_.TauCetiBridges.From9a422c5.goal.Representation.toCoinvariantsMkQ.{u_6, u_7, u_8} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Representation.toCoinvariantsMkQ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Submodule.quotientPi.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotientPi.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Submodule.quotientPi
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.WeierstrassCurve.Affine.CoordinateRing.XClass.{r} : _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.CoordinateRing.XClass.{r} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.CoordinateRing.XClass
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.WeierstrassCurve.Affine.CoordinateRing.YClass.{r} : _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.CoordinateRing.YClass.{r} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.CoordinateRing.YClass
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.WeierstrassCurve.Affine.CoordinateRing.map.{r, s} : _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.CoordinateRing.map.{r, s} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.CoordinateRing.map
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupCohomology.isoCocycles₁.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.isoCocycles₁.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.isoCocycles₁
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupCohomology.isoCocycles₂.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.isoCocycles₂.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.isoCocycles₂
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupCohomology.mapCocycles₁.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.mapCocycles₁.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.mapCocycles₁
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupCohomology.mapCocycles₂.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.mapCocycles₂.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.mapCocycles₂
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupCohomologyIsoExt.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupCohomologyIsoExt.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupCohomologyIsoExt
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupHomology.H1Iso.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupHomology.H1Iso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupHomology.H1Iso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupHomology.isoCycles₁.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupHomology.isoCycles₁.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupHomology.isoCycles₁
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupHomology.isoCycles₂.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupHomology.isoCycles₂.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupHomology.isoCycles₂
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupHomology.mapCycles₁.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupHomology.mapCycles₁.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupHomology.mapCycles₁
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.instAlgebraQuotientIdealResidueField.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.instAlgebraQuotientIdealResidueField.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.instAlgebraQuotientIdealResidueField
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.localCohomology.diagram.{u, v₁, u₁} : _root_.TauCetiBridges.From9a422c5.goal.localCohomology.diagram.{u, v₁, u₁} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.localCohomology.diagram
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.localizedQuotientEquiv.{u_5, u_7} : _root_.TauCetiBridges.From9a422c5.goal.localizedQuotientEquiv.{u_5, u_7} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.localizedQuotientEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.Minpoly.toAdjoin.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.Minpoly.toAdjoin.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.Minpoly.toAdjoin
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.equiv'.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.equiv'.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.equiv'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.mapAlgHom.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.mapAlgHom.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.mapAlgHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.mapRingEquiv.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.mapRingEquiv.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.mapRingEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.powerBasis.{u_5} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.powerBasis.{u_5} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.powerBasis
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.powerBasis'.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.powerBasis'.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.powerBasis'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AlgHom.liftOfSurjective.{u_5, u_6, u_7, u_8} : _root_.TauCetiBridges.From9a422c5.goal.AlgHom.liftOfSurjective.{u_5, u_6, u_7, u_8} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AlgHom.liftOfSurjective
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.SpectralSequence.homologyData.{v_1, u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.homologyData.{v_1, u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.homologyData
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.GrothendieckTopology.MayerVietorisSquare.fromBiprod.{w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.GrothendieckTopology.MayerVietorisSquare.fromBiprod.{w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.GrothendieckTopology.MayerVietorisSquare.fromBiprod
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.GrothendieckTopology.MayerVietorisSquare.toBiprod.{w, v, u} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.GrothendieckTopology.MayerVietorisSquare.toBiprod.{w, v, u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.GrothendieckTopology.MayerVietorisSquare.toBiprod
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Field.Emb.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.Field.Emb.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Field.Emb
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Field.absoluteGaloisGroup.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Field.absoluteGaloisGroup.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Field.absoluteGaloisGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.HomologicalComplex.coinvariantsTensorObj.{u, u_1} : _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.coinvariantsTensorObj.{u, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.HomologicalComplex.coinvariantsTensorObj
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.Fiber.{u_1, u_3} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.Fiber.{u_1, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.Fiber
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.ResidueField.mapₐ.{u_1, u_3, u_4} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.ResidueField.mapₐ.{u_1, u_3, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.ResidueField.mapₐ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Ideal.quotientKerEquivRange.{u_5, u_6, u_7} : _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotientKerEquivRange.{u_5, u_6, u_7} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Ideal.quotientKerEquivRange
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsLocalRing.ResidueField.mapAlgEquiv.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.mapAlgEquiv.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.mapAlgEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsLocalRing.ResidueField.mapAut.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.mapAut.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.mapAut
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LieSubmodule.Quotient.lieQuotientLieRingModule.{u, v, w} : _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.lieQuotientLieRingModule.{u, v, w} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.lieQuotientLieRingModule
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Localization.awayEquivAdjoin.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Localization.awayEquivAdjoin.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Localization.awayEquivAdjoin
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.SplittingFieldAuxAux.match_1.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingFieldAuxAux.match_1.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingFieldAuxAux.match_1
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.removeFactor.{v} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.removeFactor.{v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.removeFactor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.Tor.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.Tor.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.Tor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.coinvariantsAdjunction.{w, u, v} : _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsAdjunction.{w, u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsAdjunction
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.coinvariantsTensorFreeLEquiv.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsTensorFreeLEquiv.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsTensorFreeLEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.coinvariantsTensorMk.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsTensorMk.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsTensorMk
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.indMap.{u, v, v', u_1} : _root_.TauCetiBridges.From9a422c5.goal.Rep.indMap.{u, v, v', u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.indMap
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.indResHomEquiv.{w, u, v, v'} : _root_.TauCetiBridges.From9a422c5.goal.Rep.indResHomEquiv.{w, u, v, v'} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.indResHomEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.indToCoind.{w, u, v} : _root_.TauCetiBridges.From9a422c5.goal.Rep.indToCoind.{w, u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.indToCoind
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.quotientToCoinvariants.{w, u, v} : _root_.TauCetiBridges.From9a422c5.goal.Rep.quotientToCoinvariants.{w, u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.quotientToCoinvariants
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.toCoinvariantsMkQ.{w, u, v} : _root_.TauCetiBridges.From9a422c5.goal.Rep.toCoinvariantsMkQ.{w, u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.toCoinvariantsMkQ
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.SeparableClosure.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.SeparableClosure.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.SeparableClosure
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.WeierstrassCurve.Affine.CoordinateRing.XYIdeal.{r} : _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.CoordinateRing.XYIdeal.{r} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.CoordinateRing.XYIdeal
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.autAdjoinRootXPowSubCHom.{u} : _root_.TauCetiBridges.From9a422c5.goal.autAdjoinRootXPowSubCHom.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.autAdjoinRootXPowSubCHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupCohomology.H1IsoOfIsTrivial.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.H1IsoOfIsTrivial.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.H1IsoOfIsTrivial
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupCohomology.H1π.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.H1π.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.H1π
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupCohomology.H2π.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.H2π.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.H2π
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupCohomologyIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupCohomologyIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupCohomologyIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupHomology.H1ToTensorOfIsTrivial.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupHomology.H1ToTensorOfIsTrivial.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupHomology.H1ToTensorOfIsTrivial
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupHomology.H1π.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupHomology.H1π.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupHomology.H1π
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupHomology.H2π.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupHomology.H2π.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupHomology.H2π
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupHomology.shortComplexH0.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupHomology.shortComplexH0.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupHomology.shortComplexH0
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.algHomOfDvd.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.algHomOfDvd.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.algHomOfDvd
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.mapAlgEquiv.{u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.mapAlgEquiv.{u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.mapAlgEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.tensorAlgEquiv.{u_6, u_7, u_8} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.tensorAlgEquiv.{u_6, u_7, u_8} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.tensorAlgEquiv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Algebra.QuasiFinite.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Algebra.QuasiFinite.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Algebra.QuasiFinite
  intros
  bridge_structure

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.SpectralSequence.homologyIso'.{v_1, u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.homologyIso'.{v_1, u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.homologyIso'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Field.finSepDegree.{u, v} : _root_.TauCetiBridges.From9a422c5.goal.Field.finSepDegree.{u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Field.finSepDegree
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Field.instGroupAbsoluteGaloisGroup.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Field.instGroupAbsoluteGaloisGroup.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Field.instGroupAbsoluteGaloisGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Field.instTopologicalSpaceAbsoluteGaloisGroup.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Field.instTopologicalSpaceAbsoluteGaloisGroup.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Field.instTopologicalSpaceAbsoluteGaloisGroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsLocalRing.ResidueField.instMulSemiringAction.{u_1, u_4} : _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.instMulSemiringAction.{u_1, u_4} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsLocalRing.ResidueField.instMulSemiringAction
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.LieSubmodule.Quotient.mk'.{u, v, w} : _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.mk'.{u, v, w} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.LieSubmodule.Quotient.mk'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.SplittingFieldAuxAux.{u} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingFieldAuxAux.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingFieldAuxAux
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.FiniteCyclicGroup.coinvariantsTensorResolutionIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.coinvariantsTensorResolutionIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.coinvariantsTensorResolutionIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.FiniteCyclicGroup.groupCohomologyIsoEven.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.groupCohomologyIsoEven.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.groupCohomologyIsoEven
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.FiniteCyclicGroup.groupCohomologyIsoOdd.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.groupCohomologyIsoOdd.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.groupCohomologyIsoOdd
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.coinvariantsTensorIndHom.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsTensorIndHom.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsTensorIndHom
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.coinvariantsTensorIndInv.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsTensorIndInv.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsTensorIndInv
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.indFunctor.{w, u, v, v'} : _root_.TauCetiBridges.From9a422c5.goal.Rep.indFunctor.{w, u, v, v'} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.indFunctor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.quotientToCoinvariantsFunctor.{w, u, v} : _root_.TauCetiBridges.From9a422c5.goal.Rep.quotientToCoinvariantsFunctor.{w, u, v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.quotientToCoinvariantsFunctor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.torIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.torIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.torIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.WeierstrassCurve.Affine.CoordinateRing.basis.{r} : _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.CoordinateRing.basis.{r} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.WeierstrassCurve.Affine.CoordinateRing.basis
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.autAdjoinRootXPowSubC.{u} : _root_.TauCetiBridges.From9a422c5.goal.autAdjoinRootXPowSubC.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.autAdjoinRootXPowSubC
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupCohomology.coindIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.coindIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupCohomology.coindIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupHomology.inhomogeneousChainsIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupHomology.inhomogeneousChainsIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupHomology.inhomogeneousChainsIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupHomology.mkH1OfIsTrivial.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupHomology.mkH1OfIsTrivial.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupHomology.mkH1OfIsTrivial
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupHomology.opcyclesIso₀.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupHomology.opcyclesIso₀.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupHomology.opcyclesIso₀
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.minpoly.equivAdjoin.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.minpoly.equivAdjoin.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.minpoly.equivAdjoin
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.algEquivOfAssociated.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.algEquivOfAssociated.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.algEquivOfAssociated
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Algebra.adjoin.powerBasis'.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Algebra.adjoin.powerBasis'.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Algebra.adjoin.powerBasis'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.SpectralSequence.homologyIso.{v_1, u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.homologyIso.{v_1, u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.SpectralSequence.homologyIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.SplittingFieldAux.{u} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingFieldAux.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingFieldAux
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.FiniteCyclicGroup.groupCohomologyπEven.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.groupCohomologyπEven.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.groupCohomologyπEven
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.FiniteCyclicGroup.groupCohomologyπOdd.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.groupCohomologyπOdd.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.groupCohomologyπOdd
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.coinvariantsTensorIndIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsTensorIndIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsTensorIndIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.indResAdjunction.{w, u, v, v'} : _root_.TauCetiBridges.From9a422c5.goal.Rep.indResAdjunction.{w, u, v, v'} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.indResAdjunction
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.ValuationSubring.inertiaSubgroup.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.ValuationSubring.inertiaSubgroup.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.ValuationSubring.inertiaSubgroup
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupHomology.H0Iso.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupHomology.H0Iso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupHomology.H0Iso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupHomology.H1AddEquivOfIsTrivial.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupHomology.H1AddEquivOfIsTrivial.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupHomology.H1AddEquivOfIsTrivial
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupHomology.coinfNatTrans.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupHomology.coinfNatTrans.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupHomology.coinfNatTrans
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupHomologyIsoTor.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupHomologyIsoTor.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupHomologyIsoTor
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.AdjoinRoot.algEquivOfEq.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.algEquivOfEq.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.AdjoinRoot.algEquivOfEq
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.spectralSequence.{v_1, u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.spectralSequence.{v_1, u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.spectralSequence
  intros
  unfold _root_.TauCetiBridges.From9a422c5.OLD.CategoryTheory.Abelian.SpectralObject.spectralSequence _root_.CategoryTheory.Abelian.SpectralObject.spectralSequence; (try rw [_root_.TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.SpectralSequence.page]); (try rw [_root_.TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.SpectralSequence.homologyIso]); rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.IsPrimitiveRoot.integralPowerBasis.{u} : _root_.TauCetiBridges.From9a422c5.goal.IsPrimitiveRoot.integralPowerBasis.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.IsPrimitiveRoot.integralPowerBasis
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.SplittingFieldAux.field.{u} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingFieldAux.field.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingFieldAux.field
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.PowerBasis.ofAdjoinEqTop'.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.PowerBasis.ofAdjoinEqTop'.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.PowerBasis.ofAdjoinEqTop'
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.coinvariantsTensorIndNatIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsTensorIndNatIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.coinvariantsTensorIndNatIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupHomologyIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupHomologyIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupHomologyIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.E₂SpectralSequence.{v_1, u_1} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.E₂SpectralSequence.{v_1, u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.E₂SpectralSequence
  intros
  unfold _root_.TauCetiBridges.From9a422c5.OLD.CategoryTheory.Abelian.SpectralObject.E₂SpectralSequence _root_.CategoryTheory.Abelian.SpectralObject.E₂SpectralSequence
  congr 1 <;> (try rfl)
  congr 1 <;> (try rfl)
  all_goals (try rw [_root_.TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.spectralSequence])
  all_goals (try rfl)
  all_goals (first | rfl | (rw [← _root_.TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.spectralSequence]; rfl))

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.spectralSequenceHomologyData.{v_1, u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.spectralSequenceHomologyData.{v_1, u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.spectralSequenceHomologyData
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CategoryTheory.Abelian.SpectralObject.spectralSequencePageXIso.{v_1, u_1, u_2, u_3} : _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.spectralSequencePageXIso.{v_1, u_1, u_2, u_3} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CategoryTheory.Abelian.SpectralObject.spectralSequencePageXIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.SplittingFieldAux.algebra.{u} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingFieldAux.algebra.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingFieldAux.algebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.FiniteCyclicGroup.groupHomologyIsoEven.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.groupHomologyIsoEven.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.groupHomologyIsoEven
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.FiniteCyclicGroup.groupHomologyIsoOdd.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.groupHomologyIsoOdd.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.groupHomologyIsoOdd
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupHomology.coinvariantsTensorResProjectiveResolutionIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupHomology.coinvariantsTensorResProjectiveResolutionIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupHomology.coinvariantsTensorResProjectiveResolutionIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.SplittingField.{v} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingField.{v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingField
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.FiniteCyclicGroup.groupHomologyπEven.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.groupHomologyπEven.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.groupHomologyπEven
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Rep.FiniteCyclicGroup.groupHomologyπOdd.{u} : _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.groupHomologyπOdd.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Rep.FiniteCyclicGroup.groupHomologyπOdd
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.groupHomology.indIso.{u} : _root_.TauCetiBridges.From9a422c5.goal.groupHomology.indIso.{u} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.groupHomology.indIso
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CyclotomicField.{w} : _root_.TauCetiBridges.From9a422c5.goal.CyclotomicField.{w} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CyclotomicField
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.GaloisField : _root_.TauCetiBridges.From9a422c5.goal.GaloisField := by
  delta _root_.TauCetiBridges.From9a422c5.goal.GaloisField
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.SplittingField.instSMulOfIsScalarTower.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingField.instSMulOfIsScalarTower.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingField.instSMulOfIsScalarTower
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CyclotomicField.instSMulOfAlgebra.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CyclotomicField.instSMulOfAlgebra.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CyclotomicField.instSMulOfAlgebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.SplittingField.instCommRing.{v} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingField.instCommRing.{v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingField.instCommRing
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.SplittingField.algEquivSplittingFieldAux.{v} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingField.algEquivSplittingFieldAux.{v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingField.algEquivSplittingFieldAux
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.SplittingField.instAlgebra.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingField.instAlgebra.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingField.instAlgebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.SplittingField.instAlgebra_1.{v} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingField.instAlgebra_1.{v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingField.instAlgebra_1
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.SplittingField.instGroupWithZero.{v} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingField.instGroupWithZero.{v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingField.instGroupWithZero
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CyclotomicField.instField.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.CyclotomicField.instField.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CyclotomicField.instField
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.SplittingField.instField.{v} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingField.instField.{v} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.SplittingField.instField
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.instFieldGaloisField : _root_.TauCetiBridges.From9a422c5.goal.instFieldGaloisField := by
  delta _root_.TauCetiBridges.From9a422c5.goal.instFieldGaloisField
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CyclotomicField.instAlgebra.{u_1, u_2} : _root_.TauCetiBridges.From9a422c5.goal.CyclotomicField.instAlgebra.{u_1, u_2} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CyclotomicField.instAlgebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.Gal.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.Gal.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.Gal
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.instAlgebraZModGaloisField : _root_.TauCetiBridges.From9a422c5.goal.instAlgebraZModGaloisField := by
  delta _root_.TauCetiBridges.From9a422c5.goal.instAlgebraZModGaloisField
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.CyclotomicField.algebra.{w} : _root_.TauCetiBridges.From9a422c5.goal.CyclotomicField.algebra.{w} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.CyclotomicField.algebra
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.instEquivLikeGalSplittingField.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.instEquivLikeGalSplittingField.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.instEquivLikeGalSplittingField
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.instGroupGal.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.instGroupGal.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.instGroupGal
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.Gal.galActionAux.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.Gal.galActionAux.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.Gal.galActionAux
  intros
  rfl

@[bridge] theorem TauCetiBridges.From9a422c5.bridge.Polynomial.instMulSemiringActionGalSplittingField.{u_1} : _root_.TauCetiBridges.From9a422c5.goal.Polynomial.instMulSemiringActionGalSplittingField.{u_1} := by
  delta _root_.TauCetiBridges.From9a422c5.goal.Polynomial.instMulSemiringActionGalSplittingField
  intros
  rfl

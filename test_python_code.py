import runpy
import unittest
from pathlib import Path


model = runpy.run_path(str(Path(__file__).with_name("Python Code")))


class CottontailModelTests(unittest.TestCase):

    def setUp(self):
        self.observations = [
            {"year": 2010, "population": 178.0, "se": 0.0, "density": 0.0},
            {"year": 2011, "population": 109.0, "se": 0.0, "density": 0.0},
            {"year": 2012, "population": 102.0, "se": 0.0, "density": 0.0},
        ]
        self.capacity = 267.0

    def test_recruitment_is_finite_and_positive(self):
        recruitment = model["fit_recruitment"](
            self.observations, model["SURVIVAL"], self.capacity
        )
        self.assertGreater(recruitment, 0)
        self.assertTrue(recruitment < float("inf"))

    def test_invalid_parameters_are_rejected(self):
        with self.assertRaises(ValueError):
            model["next_population"](-1, 0.304, 1.0, 267)
        with self.assertRaises(ValueError):
            model["next_population"](100, 1.5, 1.0, 267)

    def test_project_has_requested_year_count(self):
        recruitment = model["fit_recruitment"](
            self.observations, model["SURVIVAL"], self.capacity
        )
        series = model["project"](
            2012, 102, model["FORECAST_YEARS"],
            model["SURVIVAL"], recruitment, self.capacity
        )
        self.assertEqual(len(series), 11)
        self.assertEqual(series[0][0], 2012)
        self.assertEqual(series[-1][0], 2022)
        self.assertTrue(all(population >= 0 for _, population in series))

    def test_negative_year_count_is_rejected(self):
        with self.assertRaises(ValueError):
            model["project"](2012, 102, -1, 0.304, 1.0, 267)


if __name__ == "__main__":
    unittest.main()

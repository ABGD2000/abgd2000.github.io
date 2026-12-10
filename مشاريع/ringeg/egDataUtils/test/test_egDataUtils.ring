load "../egDataUtils.ring"

pass_count = 0
fail_count = 0
err_count = 0



# ==========================================
# Section 1 — np, pd, io, ml, dl, nlp, utils, DataUtils
# ==========================================

try
        see islist(np) + nl
        assert_eq(islist(np), 1, "np : اختبار 1")
catch
        see "np : فشل : في اختبار 1" + nl
        err_count++
done

try
        np["sample"] = 42
        assert_eq(np["sample"], 42, "np : اختبار 2")
catch
        see "np : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(islist(pd), 1, "pd : اختبار 1")
catch
        see "pd : فشل : في اختبار 1" + nl
        err_count++
done

try
        pd["sample"] = "ok"
        assert_eq(pd["sample"], "ok", "pd : اختبار 2")
catch
        see "pd : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(islist(io), 1, "io : اختبار 1")
catch
        see "io : فشل : في اختبار 1" + nl
        err_count++
done

try
        io["sample"] = true
        assert_eq(io["sample"], true, "io : اختبار 2")
catch
        see "io : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(islist(ml), 1, "ml : اختبار 1")
catch
        see "ml : فشل : في اختبار 1" + nl
        err_count++
done

try
        ml["sample"] = 0.95
        assert_eq(ml["sample"], 0.95, "ml : اختبار 2")
catch
        see "ml : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(islist(dl), 1, "dl : اختبار 1")
catch
        see "dl : فشل : في اختبار 1" + nl
        err_count++
done

try
        dl["sample"] = "nn"
        assert_eq(dl["sample"], "nn", "dl : اختبار 2")
catch
        see "dl : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(islist(nlp), 1, "nlp : اختبار 1")
catch
        see "nlp : فشل : في اختبار 1" + nl
        err_count++
done

try
        nlp["sample"] = "text"
        assert_eq(nlp["sample"], "text", "nlp : اختبار 2")
catch
        see "nlp : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(islist(utils), 1, "utils : اختبار 1")
catch
        see "utils : فشل : في اختبار 1" + nl
        err_count++
done

try
        utils["sample"] = 100
        assert_eq(utils["sample"], 100, "utils : اختبار 2")
catch
        see "utils : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(islist(DataUtils), 1, "DataUtils : اختبار 1")
catch
        see "DataUtils : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(DataUtils), 7, "DataUtils : اختبار 2")
catch
        see "DataUtils : فشل : في اختبار 2" + nl
        err_count++
done

# ==========================================
# Section 2 — Basic Statistics & Array Ops
# ==========================================

try
        assert_eq(call isin(10, [5, 10, 15]), true, "isin : اختبار 1")
catch
        see "isin : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call isin(99, [5, 10, 15]), false, "isin : اختبار 2")
catch
        see "isin : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egin(15, [5, 10, 15]), true, "egin : اختبار 1")
catch
        see "egin : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egin(1, [5, 10, 15]), false, "egin : اختبار 2")
catch
        see "egin : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(len(call egkeys([["a", 1], ["b", 2]])), 2, "egkeys : اختبار 1")
catch
        see "egkeys : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egkeys([])), 0, "egkeys : اختبار 2")
catch
        see "egkeys : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egsum([5, 10, 15]), 30, "egsum : اختبار 1")
catch
        see "egsum : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egsum([-5, 5, 10]), 10, "egsum : اختبار 2")
catch
        see "egsum : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egmean([5, 10, 15]), 10, "egmean : اختبار 1")
catch
        see "egmean : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egmean([2, 4, 6, 8]), 5, "egmean : اختبار 2")
catch
        see "egmean : فشل : في اختبار 2" + nl
        err_count++
done

try
        see call egmax([5, 10, 15]) + nl
        assert_eq(call egmax([5, 10, 15]), 15, "egmax : اختبار 1")
catch
        see "egmax : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egmax([-20, -5, -100]), -5, "egmax : اختبار 2")
catch
        see "egmax : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egmin([5, 10, 15]), 5, "egmin : اختبار 1")
catch
        see "egmin : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egmin([-20, -5, -100]), -100, "egmin : اختبار 2")
catch
        see "egmin : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egstd([5, 5, 5]), 0, "egstd : اختبار 1")
catch
        see "egstd : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egstd([0, 0, 0, 0]), 0, "egstd : اختبار 2")
catch
        see "egstd : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egvar([5, 5, 5]), 0, "egvar : اختبار 1")
catch
        see "egvar : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egvar([2, 2, 2, 2]), 0, "egvar : اختبار 2")
catch
        see "egvar : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egmedian([5, 15, 10]), 10, "egmedian : اختبار 1")
catch
        see "egmedian : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egmedian([2, 4, 6, 8]), 5, "egmedian : اختبار 2")
catch
        see "egmedian : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egmode([1, 2, 2, 3]), 2, "egmode : اختبار 1")
catch
        see "egmode : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egmode([7, 7, 7, 1]), 7, "egmode : اختبار 2")
catch
        see "egmode : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egpercentile([10, 20, 30, 40], 50), 30, "egpercentile : اختبار 1")
catch
        see "egpercentile : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egpercentile([10, 20, 30, 40], 100), 40, "egpercentile : اختبار 2")
catch
        see "egpercentile : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egcorr([1, 2, 3], [2, 4, 6]), 1, "egcorr : اختبار 1")
catch
        see "egcorr : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egcorr([1, 2, 3], [-2, -4, -6]), -1, "egcorr : اختبار 2")
catch
        see "egcorr : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egcov([5, 5, 5], [1, 2, 3]), 0, "egcov : اختبار 1")
catch
        see "egcov : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egcov([1, 3], [1, 3]), 1, "egcov : اختبار 2")
catch
        see "egcov : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egskew([1, 2, 3, 4]), 0, "egskew : اختبار 1")
catch
        see "egskew : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egskew([10, 20, 30, 40]), 0, "egskew : اختبار 2")
catch
        see "egskew : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egkurtosis([1, 2, 3, 4, 5]), -1.2, "egkurtosis : اختبار 1")
catch
        see "egkurtosis : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egkurtosis([2, 4, 6, 8, 10]), -1.2, "egkurtosis : اختبار 2")
catch
        see "egkurtosis : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egzscore([5, 5, 5]), [0, 0, 0], "egzscore : اختبار 1")
catch
        see "egzscore : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egzscore([10, 20, 30])), 3, "egzscore : اختبار 2")
catch
        see "egzscore : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egarange(0, 5, 1), [0, 1, 2, 3, 4], "egarange : اختبار 1")
catch
        see "egarange : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egarange(2, 8, 2), [2, 4, 6], "egarange : اختبار 2")
catch
        see "egarange : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egreshape([1, 2, 3, 4], 2, 2), [[1, 2], [3, 4]], "egreshape : اختبار 1")
catch
        see "egreshape : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egreshape([1, 2], 1, 3), [[1, 2, 0]], "egreshape : اختبار 2")
catch
        see "egreshape : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egflatten([[1, 2], [3, 4]]), [1, 2, 3, 4], "egflatten : اختبار 1")
catch
        see "egflatten : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egflatten([[5], [6, 7]]), [5, 6, 7], "egflatten : اختبار 2")
catch
        see "egflatten : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egconcatenate([1, 2], [3, 4]), [1, 2, 3, 4], "egconcatenate : اختبار 1")
catch
        see "egconcatenate : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egconcatenate([], [9]), [9], "egconcatenate : اختبار 2")
catch
        see "egconcatenate : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(len(call egsplit([1, 2, 3, 4], 2)), 2, "egsplit : اختبار 1")
catch
        see "egsplit : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egsplit([1, 2, 3, 4, 5, 6], 3)), 3, "egsplit : اختبار 2")
catch
        see "egsplit : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egwhere([true, false, true], 1, 0), [1, 0, 1], "egwhere : اختبار 1")
catch
        see "egwhere : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egwhere([false, false], "A", "B"), ["B", "B"], "egwhere : اختبار 2")
catch
        see "egwhere : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egclip([-5, 5, 20], 0, 10), [0, 5, 10], "egclip : اختبار 1")
catch
        see "egclip : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egclip([1, 2, 3], 0, 5), [1, 2, 3], "egclip : اختبار 2")
catch
        see "egclip : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egabs([-3, 0, 4]), [3, 0, 4], "egabs : اختبار 1")
catch
        see "egabs : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egabs([-10, -20]), [10, 20], "egabs : اختبار 2")
catch
        see "egabs : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egsign([-5, 0, 8]), [-1, 0, 1], "egsign : اختبار 1")
catch
        see "egsign : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egsign([0, 100, -1]), [0, 1, -1], "egsign : اختبار 2")
catch
        see "egsign : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egdiff([10, 15, 25]), [5, 10], "egdiff : اختبار 1")
catch
        see "egdiff : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egdiff([5, 5, 5]), [0, 0], "egdiff : اختبار 2")
catch
        see "egdiff : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egcumsum([1, 2, 3]), [1, 3, 6], "egcumsum : اختبار 1")
catch
        see "egcumsum : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egcumsum([5, -5, 10]), [5, 0, 10], "egcumsum : اختبار 2")
catch
        see "egcumsum : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egcumprod([2, 3, 4]), [2, 6, 24], "egcumprod : اختبار 1")
catch
        see "egcumprod : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egcumprod([5, 0, 10]), [5, 0, 0], "egcumprod : اختبار 2")
catch
        see "egcumprod : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egunique([1, 2, 2, 3, 1]), [1, 2, 3], "egunique : اختبار 1")
catch
        see "egunique : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egunique([5, 5, 5]), [5], "egunique : اختبار 2")
catch
        see "egunique : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egsort([30, 10, 20]), [10, 20, 30], "egsort : اختبار 1")
catch
        see "egsort : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egsort([3, 1, 2]), [1, 2, 3], "egsort : اختبار 2")
catch
        see "egsort : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egargsort([30, 10, 20]), [2, 3, 1], "egargsort : اختبار 1")
catch
        see "egargsort : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egargsort([100, 50]), [2, 1], "egargsort : اختبار 2")
catch
        see "egargsort : فشل : في اختبار 2" + nl
        err_count++
done

# ==========================================
# Section 3 — Math & Matrix Operations
# ==========================================

try
        assert_eq(call egsin([0]), [0], "egsin : اختبار 1")
catch
        see "egsin : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egsin([0, 1])), 2, "egsin : اختبار 2")
catch
        see "egsin : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egcos([0]), [1], "egcos : اختبار 1")
catch
        see "egcos : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egcos([0, 1])), 2, "egcos : اختبار 2")
catch
        see "egcos : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egtan([0]), [0], "egtan : اختبار 1")
catch
        see "egtan : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egtan([0, 1])), 2, "egtan : اختبار 2")
catch
        see "egtan : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egexp([0]), [1], "egexp : اختبار 1")
catch
        see "egexp : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egexp([0, 1])), 2, "egexp : اختبار 2")
catch
        see "egexp : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call eglog([1]), [0], "eglog : اختبار 1")
catch
        see "eglog : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call eglog([1, 2])), 2, "eglog : اختبار 2")
catch
        see "eglog : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call eglog10([1]), [0], "eglog10 : اختبار 1")
catch
        see "eglog10 : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call eglog10([100]), [2], "eglog10 : اختبار 2")
catch
        see "eglog10 : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egsqrt([4, 9]), [2, 3], "egsqrt : اختبار 1")
catch
        see "egsqrt : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egsqrt([0, 16]), [0, 4], "egsqrt : اختبار 2")
catch
        see "egsqrt : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egsquare([2, 3]), [4, 9], "egsquare : اختبار 1")
catch
        see "egsquare : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egsquare([-4, 5]), [16, 25], "egsquare : اختبار 2")
catch
        see "egsquare : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egpower([2, 3], 3), [8, 27], "egpower : اختبار 1")
catch
        see "egpower : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egpower([5, 6], 0), [1, 1], "egpower : اختبار 2")
catch
        see "egpower : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egdot([1, 2, 3], [4, 5, 6]), 32, "egdot : اختبار 1")
catch
        see "egdot : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egdot([1, 2], [1, 2, 3]), 0, "egdot : اختبار 2")
catch
        see "egdot : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egmatmul([[1, 2], [3, 4]], [[2, 0], [1, 2]]), [[4, 4], [10, 8]], "egmatmul : اختبار 1")
catch
        see "egmatmul : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egmatmul([[1, 2]], [[1], [2], [3]]), [], "egmatmul : اختبار 2")
catch
        see "egmatmul : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egtranspose([[1, 2, 3], [4, 5, 6]]), [[1, 4], [2, 5], [3, 6]], "egtranspose : اختبار 1")
catch
        see "egtranspose : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egtranspose([[7, 8]]), [[7], [8]], "egtranspose : اختبار 2")
catch
        see "egtranspose : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egidentity(2), [[1, 0], [0, 1]], "egidentity : اختبار 1")
catch
        see "egidentity : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egidentity(1), [[1]], "egidentity : اختبار 2")
catch
        see "egidentity : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egzeros(2, 2), [[0, 0], [0, 0]], "egzeros : اختبار 1")
catch
        see "egzeros : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egzeros(1, 3), [[0, 0, 0]], "egzeros : اختبار 2")
catch
        see "egzeros : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egones(2, 2), [[1, 1], [1, 1]], "egones : اختبار 1")
catch
        see "egones : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egones(1, 2), [[1, 1]], "egones : اختبار 2")
catch
        see "egones : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egrandom_seed(123)
        r1 = call egrand(2, 2)
        call egrandom_seed(123)
        r2 = call egrand(2, 2)
        assert_eq(r1, r2, "egrandom_seed : اختبار 1")
catch
        see "egrandom_seed : فشل : في اختبار 1" + nl
        err_count++
done

try
        call egrandom_seed(42)
        assert_eq(len(call egrand(1, 3)[1]), 3, "egrandom_seed : اختبار 2")
catch
        see "egrandom_seed : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(len(call egrand(2, 3)), 2, "egrand : اختبار 1")
catch
        see "egrand : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egrand(2, 3)[1]), 3, "egrand : اختبار 2")
catch
        see "egrand : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egrandint(5, 5, 2, 2), [[5, 5], [5, 5]], "egrandint : اختبار 1")
catch
        see "egrandint : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egrandint(1, 10, 2, 3)), 2, "egrandint : اختبار 2")
catch
        see "egrandint : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(len(call egnormal(0, 1, 5)), 5, "egnormal : اختبار 1")
catch
        see "egnormal : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egnormal(10, 2, 3)), 3, "egnormal : اختبار 2")
catch
        see "egnormal : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call eguniform(7, 7, 3), [7, 7, 7], "eguniform : اختبار 1")
catch
        see "eguniform : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call eguniform(0, 1, 4)), 4, "eguniform : اختبار 2")
catch
        see "eguniform : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egdet([[1, 2], [3, 4]]), -2, "egdet : اختبار 1")
catch
        see "egdet : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egdet([[5]]), 5, "egdet : اختبار 2")
catch
        see "egdet : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call eginv([[1, 2], [2, 4]]), [], "eginv : اختبار 1")
catch
        see "eginv : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call eginv([[1, 0], [0, 1]]), [[1, 0], [0, 1]], "eginv : اختبار 2")
catch
        see "eginv : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egeig([[2, 0], [0, 3]]), [3, 2], "egeig : اختبار 1")
catch
        see "egeig : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egeig([[1, 2, 3]]), [], "egeig : اختبار 2")
catch
        see "egeig : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egfft([5]), [5], "egfft : اختبار 1")
catch
        see "egfft : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egfft([1, 2])), 2, "egfft : اختبار 2")
catch
        see "egfft : فشل : في اختبار 2" + nl
        err_count++
done

# ==========================================
# Section 4 — DataFrame (pd) Functions
# ==========================================

try
        df_test = call egDataFrame(["name", "age"], [["Ali", 20], ["Sara", 25]])
        assert_eq(df_test["columns"], ["name", "age"], "egDataFrame : اختبار 1")
catch
        see "egDataFrame : فشل : في اختبار 1" + nl
        err_count++
done

try
        df_test2 = call egDataFrame(["x"], [[10]])
        assert_eq(len(df_test2["data"]), 1, "egDataFrame : اختبار 2")
catch
        see "egDataFrame : فشل : في اختبار 2" + nl
        err_count++
done

try
        df_s = call egDataFrame(["a", "b"], [[1, 2], [3, 4]])
        call egshow(df_s)
        assert_eq(1, 1, "egshow : اختبار 1")
catch
        see "egshow : فشل : في اختبار 1" + nl
        err_count++
done

try
        call egshow(call egDataFrame(["col"], [[99]]))
        assert_eq(1, 1, "egshow : اختبار 2")
catch
        see "egshow : فشل : في اختبار 2" + nl
        err_count++
done

try
        df_sh = call egDataFrame(["a", "b"], [[1, 2], [3, 4], [5, 6]])
        assert_eq(call egshape(df_sh), [3, 2], "egshape : اختبار 1")
catch
        see "egshape : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egshape(call egDataFrame(["x"], [])), [0, 1], "egshape : اختبار 2")
catch
        see "egshape : فشل : في اختبار 2" + nl
        err_count++
done

try
        df_h = call egDataFrame(["n"], [[1], [2], [3], [4]])
        assert_eq(len(call eghead(df_h, 2)["data"]), 2, "eghead : اختبار 1")
catch
        see "eghead : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call eghead(df_h, 10)["data"]), 4, "eghead : اختبار 2")
catch
        see "eghead : فشل : في اختبار 2" + nl
        err_count++
done

try
        df_t = call egDataFrame(["n"], [[1], [2], [3], [4]])
        assert_eq(call egtail(df_t, 2)["data"], [[3], [4]], "egtail : اختبار 1")
catch
        see "egtail : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egtail(df_t, 1)["data"]), 1, "egtail : اختبار 2")
catch
        see "egtail : فشل : في اختبار 2" + nl
        err_count++
done

try
        df_g = call egDataFrame(["a", "b"], [[1, 10], [2, 20]])
        assert_eq(call egget_column(df_g, "b"), [10, 20], "egget_column : اختبار 1")
catch
        see "egget_column : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egget_column(df_g, "missing"), [], "egget_column : اختبار 2")
catch
        see "egget_column : فشل : في اختبار 2" + nl
        err_count++
done

try
        df_ac = call egDataFrame(["a"], [[1], [2]])
        call egadd_column(df_ac, "b", [10, 20])
        assert_eq(len(df_ac["columns"]), 2, "egadd_column : اختبار 1")
catch
        see "egadd_column : فشل : في اختبار 1" + nl
        err_count++
done

try
        call egadd_column(df_ac, "bad", [1])
        assert_eq(len(df_ac["columns"]), 2, "egadd_column : اختبار 2")
catch
        see "egadd_column : فشل : في اختبار 2" + nl
        err_count++
done

try
        df_dc = call egDataFrame(["a", "b"], [[1, 2], [3, 4]])
        call egdrop_column(df_dc, "b")
        assert_eq(df_dc["columns"], ["a"], "egdrop_column : اختبار 1")
catch
        see "egdrop_column : فشل : في اختبار 1" + nl
        err_count++
done

try
        call egdrop_column(df_dc, "none")
        assert_eq(len(df_dc["columns"]), 1, "egdrop_column : اختبار 2")
catch
        see "egdrop_column : فشل : في اختبار 2" + nl
        err_count++
done

try
        df_f = call egDataFrame(["v"], [[5], [15], [25]])
        cond = func r { return r[1] > 10 }
        assert_eq(len(call egfilter(df_f, cond)["data"]), 2, "egfilter : اختبار 1")
catch
        see "egfilter : فشل : في اختبار 1" + nl
        err_count++
done

try
        cond2 = func r { return r[1] > 100 }
        assert_eq(len(call egfilter(df_f, cond2)["data"]), 0, "egfilter : اختبار 2")
catch
        see "egfilter : فشل : في اختبار 2" + nl
        err_count++
done

try
        df_ap = call egDataFrame(["x"], [[2], [3]])
        dbl = func v { return v * 2 }
        assert_eq(call egapply(df_ap, "x", dbl)["data"], [[4], [6]], "egapply : اختبار 1")
catch
        see "egapply : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egapply(df_ap, "unknown", dbl)["data"]), 2, "egapply : اختبار 2")
catch
        see "egapply : فشل : في اختبار 2" + nl
        err_count++
done

try
        df_d = call egDataFrame(["score"], [[10], [20]])
        desc = call egdescribe(df_d)
        assert_eq(desc["columns"], ["Column", "Mean", "Min", "Max"], "egdescribe : اختبار 1")
catch
        see "egdescribe : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(desc["data"][1][2], 15, "egdescribe : اختبار 2")
catch
        see "egdescribe : فشل : في اختبار 2" + nl
        err_count++
done

try
        m1 = call egDataFrame(["id", "v1"], [[1, "a"], [2, "b"]])
        m2 = call egDataFrame(["id", "v2"], [[1, "x"], [3, "y"]])
        assert_eq(len(call egmerge(m1, m2, "id")["data"]), 1, "egmerge : اختبار 1")
catch
        see "egmerge : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egmerge(m1, m2, "no_key")["columns"], [], "egmerge : اختبار 2")
catch
        see "egmerge : فشل : في اختبار 2" + nl
        err_count++
done

try
        df_sv = call egDataFrame(["n"], [[3], [1], [2]])
        assert_eq(call egsort_values(df_sv, "n")["data"], [[1], [2], [3]], "egsort_values : اختبار 1")
catch
        see "egsort_values : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egsort_values(df_sv, "missing")["data"]), 3, "egsort_values : اختبار 2")
catch
        see "egsort_values : فشل : في اختبار 2" + nl
        err_count++
done

try
        df_gb = call egDataFrame(["tag"], [["a"], ["b"], ["a"]])
        assert_eq(len(call eggroupby_count(df_gb, "tag")["data"]), 2, "eggroupby_count : اختبار 1")
catch
        see "eggroupby_count : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call eggroupby_count(df_gb, "missing")["data"]), 3, "eggroupby_count : اختبار 2")
catch
        see "eggroupby_count : فشل : في اختبار 2" + nl
        err_count++
done

# ==========================================
# Section 5 — IO Functions
# ==========================================

try
        call egwrite_text("tmp_test_df.csv", "a,b" + nl + "1,2" + nl)
        df_csv = call egread_csv("tmp_test_df.csv")
        assert_eq(df_csv["columns"], ["a", "b"], "egread_csv : اختبار 1")
catch
        see "egread_csv : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egread_csv("non_existent_file_xyz.csv")["columns"], [], "egread_csv : اختبار 2")
catch
        see "egread_csv : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egto_csv(call egDataFrame(["k"], [[7]]), "tmp_out_test.csv")
        assert_eq(call egexists("tmp_out_test.csv"), true, "egto_csv : اختبار 1")
catch
        see "egto_csv : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egread_text("tmp_out_test.csv")) > 0, true, "egto_csv : اختبار 2")
catch
        see "egto_csv : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egto_json(call egDataFrame(["x"], [[1]]), "tmp_out_test.json")
        assert_eq(call egexists("tmp_out_test.json"), true, "egto_json : اختبار 1")
catch
        see "egto_json : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egread_text("tmp_out_test.json")) > 0, true, "egto_json : اختبار 2")
catch
        see "egto_json : فشل : في اختبار 2" + nl
        err_count++
done

try
        jdata = call egread_json("tmp_out_test.json")
        assert_eq(islist(jdata), 1, "egread_json : اختبار 1")
catch
        see "egread_json : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egread_json("missing_json_xyz.json")["columns"], [], "egread_json : اختبار 2")
catch
        see "egread_json : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egexists("tmp_out_test.csv"), true, "egexists : اختبار 1")
catch
        see "egexists : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egexists("no_such_file_999.txt"), false, "egexists : اختبار 2")
catch
        see "egexists : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egwrite_text("tmp_io_1.txt", "hello")
        assert_eq(call egread_text("tmp_io_1.txt"), "hello", "egwrite_text : اختبار 1")
catch
        see "egwrite_text : فشل : في اختبار 1" + nl
        err_count++
done

try
        call egwrite_text("tmp_io_1.txt", "world")
        assert_eq(call egread_text("tmp_io_1.txt"), "world", "egwrite_text : اختبار 2")
catch
        see "egwrite_text : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egread_text("tmp_io_1.txt"), "world", "egread_text : اختبار 1")
catch
        see "egread_text : فشل : في اختبار 1" + nl
        err_count++
done

try
        call egwrite_text("tmp_io_2.txt", "abc")
        assert_eq(call egread_text("tmp_io_2.txt"), "abc", "egread_text : اختبار 2")
catch
        see "egread_text : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egappend_text("tmp_io_2.txt", "def")
        assert_eq(call egread_text("tmp_io_2.txt"), "abcdef", "egappend_text : اختبار 1")
catch
        see "egappend_text : فشل : في اختبار 1" + nl
        err_count++
done

try
        call egappend_text("tmp_io_2.txt", "!")
        assert_eq(call egread_text("tmp_io_2.txt"), "abcdef!", "egappend_text : اختبار 2")
catch
        see "egappend_text : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egcopy("tmp_io_2.txt", "tmp_io_copy.txt")
        assert_eq(call egread_text("tmp_io_copy.txt"), "abcdef!", "egcopy : اختبار 1")
catch
        see "egcopy : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egexists("tmp_io_copy.txt"), true, "egcopy : اختبار 2")
catch
        see "egcopy : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egmove("tmp_io_copy.txt", "tmp_io_moved.txt")
        assert_eq(call egexists("tmp_io_moved.txt"), true, "egmove : اختبار 1")
catch
        see "egmove : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egexists("tmp_io_copy.txt"), false, "egmove : اختبار 2")
catch
        see "egmove : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egdelete("tmp_io_moved.txt")
        assert_eq(call egexists("tmp_io_moved.txt"), false, "egdelete : اختبار 1")
catch
        see "egdelete : فشل : في اختبار 1" + nl
        err_count++
done

try
        call egdelete("tmp_io_1.txt")
        assert_eq(call egexists("tmp_io_1.txt"), false, "egdelete : اختبار 2")
catch
        see "egdelete : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egmkdir("tmp_test_dir_eg")
        assert_eq(call egexists("tmp_test_dir_eg"), true, "egmkdir : اختبار 1")
catch
        see "egmkdir : فشل : في اختبار 1" + nl
        err_count++
done

try
        call egmkdir("tmp_test_dir_eg")
        assert_eq(1, 1, "egmkdir : اختبار 2")
catch
        see "egmkdir : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(islist(call eglistdir(".")), 1, "eglistdir : اختبار 1")
catch
        see "eglistdir : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call eglistdir(".")) > 0, true, "eglistdir : اختبار 2")
catch
        see "eglistdir : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egget_size("tmp_io_2.txt"), 7, "egget_size : اختبار 1")
catch
        see "egget_size : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egget_size("tmp_io_2.txt") > 0, true, "egget_size : اختبار 2")
catch
        see "egget_size : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egcsv_to_json("tmp_test_df.csv", "tmp_conv.json")
        assert_eq(call egexists("tmp_conv.json"), true, "egcsv_to_json : اختبار 1")
catch
        see "egcsv_to_json : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egread_text("tmp_conv.json")) > 0, true, "egcsv_to_json : اختبار 2")
catch
        see "egcsv_to_json : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egjson_to_csv("tmp_out_test.json", "tmp_conv_out.csv")
        assert_eq(call egexists("tmp_conv_out.csv"), true, "egjson_to_csv : اختبار 1")
catch
        see "egjson_to_csv : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egread_text("tmp_conv_out.csv")) > 0, true, "egjson_to_csv : اختبار 2")
catch
        see "egjson_to_csv : فشل : في اختبار 2" + nl
        err_count++
done

try
        db_conn = call egsqlite_connect("test.db")
        assert_eq(db_conn["dbname"], "test.db", "egsqlite_connect : اختبار 1")
catch
        see "egsqlite_connect : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(islist(db_conn["tables"]), 1, "egsqlite_connect : اختبار 2")
catch
        see "egsqlite_connect : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egsqlite_execute(db_conn, "SELECT 1"), true, "egsqlite_execute : اختبار 1")
catch
        see "egsqlite_execute : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egsqlite_execute(db_conn, "CREATE TABLE t (id INT)"), true, "egsqlite_execute : اختبار 2")
catch
        see "egsqlite_execute : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egsqlite_read(db_conn, "SELECT * FROM t")["columns"], [], "egsqlite_read : اختبار 1")
catch
        see "egsqlite_read : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egsqlite_read(db_conn, "SELECT * FROM t")["data"], [], "egsqlite_read : اختبار 2")
catch
        see "egsqlite_read : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egsqlite_to_csv(db_conn, "t", "tmp_sq.csv")
        assert_eq(call egexists("tmp_sq.csv"), true, "egsqlite_to_csv : اختبار 1")
catch
        see "egsqlite_to_csv : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egread_text("tmp_sq.csv")) > 0, true, "egsqlite_to_csv : اختبار 2")
catch
        see "egsqlite_to_csv : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egfetch_url("https://example.com"), "HTTP Response from https://example.com", "egfetch_url : اختبار 1")
catch
        see "egfetch_url : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egfetch_url("https://ring-lang.org")) > 0, true, "egfetch_url : اختبار 2")
catch
        see "egfetch_url : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egdownload_file("https://example.com", "tmp_dl.txt")
        assert_eq(call egread_text("tmp_dl.txt"), "HTTP Response from https://example.com", "egdownload_file : اختبار 1")
catch
        see "egdownload_file : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egexists("tmp_dl.txt"), true, "egdownload_file : اختبار 2")
catch
        see "egdownload_file : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egread_html("https://example.com"), "HTTP Response from https://example.com", "egread_html : اختبار 1")
catch
        see "egread_html : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egread_html("https://example.com")) > 0, true, "egread_html : اختبار 2")
catch
        see "egread_html : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egzip_files(["tmp_io_2.txt"], "tmp_arc.zip"), true, "egzip_files : اختبار 1")
catch
        see "egzip_files : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egzip_files([], "tmp_empty.zip"), true, "egzip_files : اختبار 2")
catch
        see "egzip_files : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egunzip("tmp_arc.zip", "tmp_dir"), true, "egunzip : اختبار 1")
catch
        see "egunzip : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egunzip("a.zip", "b"), true, "egunzip : اختبار 2")
catch
        see "egunzip : فشل : في اختبار 2" + nl
        err_count++
done

try
        call eggzip_compress("tmp_io_2.txt")
        assert_eq(call egexists("tmp_io_2.txt.gz"), true, "egzip_compress : اختبار 1")
catch
        see "egzip_compress : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egread_text("tmp_io_2.txt.gz"), "compressed=abcdef!", "egzip_compress : اختبار 2")
catch
        see "egzip_compress : فشل : في اختبار 2" + nl
        err_count++
done

try
        call eggzip_decompress("tmp_io_2.txt.gz")
        assert_eq(call egread_text("tmp_io_2.txt"), "abcdef!", "egzip_decompress : اختبار 1")
catch
        see "egzip_decompress : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egexists("tmp_io_2.txt"), true, "egzip_decompress : اختبار 2")
catch
        see "egzip_decompress : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egsave_model(["w"=1], "tmp_model.json")
        assert_eq(call egexists("tmp_model.json"), true, "egsave_model : اختبار 1")
catch
        see "egsave_model : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egread_text("tmp_model.json")) > 0, true, "egsave_model : اختبار 2")
catch
        see "egsave_model : فشل : في اختبار 2" + nl
        err_count++
done

try
        lm = call egload_model("tmp_model.json")
        assert_eq(islist(lm), 1, "egload_model : اختبار 1")
catch
        see "egload_model : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(lm["w"], 1, "egload_model : اختبار 2")
catch
        see "egload_model : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egsave_weights(["b"=0.5], "tmp_weights.json")
        assert_eq(call egexists("tmp_weights.json"), true, "egsave_weights : اختبار 1")
catch
        see "egsave_weights : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egread_text("tmp_weights.json")) > 0, true, "egsave_weights : اختبار 2")
catch
        see "egsave_weights : فشل : في اختبار 2" + nl
        err_count++
done

try
        lw = call egload_weights("tmp_weights.json")
        assert_eq(islist(lw), 1, "egload_weights : اختبار 1")
catch
        see "egload_weights : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(lw["b"], 0.5, "egload_weights : اختبار 2")
catch
        see "egload_weights : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egiolog("first msg", "tmp_app.log")
        assert_eq(call egexists("tmp_app.log"), true, "egiolog : اختبار 1")
catch
        see "egiolog : فشل : في اختبار 1" + nl
        err_count++
done

try
        call egiolog("second msg", "tmp_app.log")
        assert_eq(len(call egread_text("tmp_app.log")) > 0, true, "egiolog : اختبار 2")
catch
        see "egiolog : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(len(call egread_log("tmp_app.log")) > 0, true, "egread_log : اختبار 1")
catch
        see "egread_log : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egread_log("tmp_app.log") != "", true, "egread_log : اختبار 2")
catch
        see "egread_log : فشل : في اختبار 2" + nl
        err_count++
done

# ==========================================
# Section 6 — ML Functions
# ==========================================

try
        lr_m = call eglinear_regression([1, 2, 3], [2, 4, 6])
        assert_eq(lr_m["a"], 2, "eglinear_regression : اختبار 1")
catch
        see "eglinear_regression : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(lr_m["b"], 0, "eglinear_regression : اختبار 2")
catch
        see "eglinear_regression : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egmlpredict(lr_m, 4), 8, "egmlpredict : اختبار 1")
catch
        see "egmlpredict : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egmlpredict(["type"="unknown"], 5), 0, "egmlpredict : اختبار 2")
catch
        see "egmlpredict : فشل : في اختبار 2" + nl
        err_count++
done

try
        poly_m = call egpolynomial_regression([1, 2], [2, 4], 1)
        assert_eq(poly_m["type"], "polynomial", "egpolynomial_regression : اختبار 1")
catch
        see "egpolynomial_regression : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(poly_m["coefficients"]), 2, "egpolynomial_regression : اختبار 2")
catch
        see "egpolynomial_regression : فشل : في اختبار 2" + nl
        err_count++
done

try
        rid_m = call egridge_regression([1, 2, 3], [2, 4, 6], 0)
        assert_eq(rid_m["a"], 2, "egridge_regression : اختبار 1")
catch
        see "egridge_regression : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(rid_m["type"], "ridge", "egridge_regression : اختبار 2")
catch
        see "egridge_regression : فشل : في اختبار 2" + nl
        err_count++
done

try
        las_m = call eglasso_regression([1, 2, 3], [2, 4, 6], 0.1)
        assert_eq(las_m["a"], 2, "eglasso_regression : اختبار 1")
catch
        see "eglasso_regression : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(las_m["b"], 0, "eglasso_regression : اختبار 2")
catch
        see "eglasso_regression : فشل : في اختبار 2" + nl
        err_count++
done

try
        knn_m = call egknn([[1, 1], [5, 5]], [0, 1], 1)
        assert_eq(knn_m["k"], 1, "egknn : اختبار 1")
catch
        see "egknn : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(knn_m["type"], "knn", "egknn : اختبار 2")
catch
        see "egknn : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egknn_predict(knn_m, [[1, 1]]), [0], "egknn_predict : اختبار 1")
catch
        see "egknn_predict : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egknn_predict(knn_m, [[5, 5]]), [1], "egknn_predict : اختبار 2")
catch
        see "egknn_predict : فشل : في اختبار 2" + nl
        err_count++
done

try
        log_m = call eglogistic_regression([[1, 2], [2, 3]], [0, 1], 0.01, 2)
        assert_eq(log_m["type"], "logistic", "eglogistic_regression : اختبار 1")
catch
        see "eglogistic_regression : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(log_m["weights"]), 2, "eglogistic_regression : اختبار 2")
catch
        see "eglogistic_regression : فشل : في اختبار 2" + nl
        err_count++
done

try
        nb_m = call egnaive_bayes([[1, 2], [3, 4]], [0, 1])
        assert_eq(nb_m["type"], "naive_bayes", "egnaive_bayes : اختبار 1")
catch
        see "egnaive_bayes : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(nb_m["classes"]), 2, "egnaive_bayes : اختبار 2")
catch
        see "egnaive_bayes : فشل : في اختبار 2" + nl
        err_count++
done

try
        dt_m = call egdecision_tree([[1], [2]], [0, 1], 3)
        assert_eq(dt_m["max_depth"], 3, "egdecision_tree : اختبار 1")
catch
        see "egdecision_tree : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(dt_m["type"], "decision_tree", "egdecision_tree : اختبار 2")
catch
        see "egdecision_tree : فشل : في اختبار 2" + nl
        err_count++
done

try
        svm_m = call egsvm([[1, 1], [2, 2]], [1, -1], 0.01, 2)
        assert_eq(svm_m["type"], "svm", "egsvm : اختبار 1")
catch
        see "egsvm : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(svm_m["weights"]), 2, "egsvm : اختبار 2")
catch
        see "egsvm : فشل : في اختبار 2" + nl
        err_count++
done

try
        km_m = call egkmeans([[1, 1], [1, 2], [8, 8], [8, 9]], 2, 3)
        assert_eq(km_m["type"], "kmeans", "egkmeans : اختبار 1")
catch
        see "egkmeans : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(km_m["centroids"]), 2, "egkmeans : اختبار 2")
catch
        see "egkmeans : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egmerge_arrays([1, 2], [3, 4]), [1, 2, 3, 4], "egmerge_arrays : اختبار 1")
catch
        see "egmerge_arrays : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egmerge_arrays([], [5]), [5], "egmerge_arrays : اختبار 2")
catch
        see "egmerge_arrays : فشل : في اختبار 2" + nl
        err_count++
done

try
        db_res = call egdbscan([[1, 1], [1, 1.1], [10, 10]], 0.5, 1)
        assert_eq(len(db_res), 3, "egdbscan : اختبار 1")
catch
        see "egdbscan : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(islist(db_res), 1, "egdbscan : اختبار 2")
catch
        see "egdbscan : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egmse([1, 2, 3], [1, 2, 3]), 0, "egmse : اختبار 1")
catch
        see "egmse : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egmse([2, 4], [0, 0]), 10, "egmse : اختبار 2")
catch
        see "egmse : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egaccuracy([1, 0, 1, 0], [1, 0, 1, 0]), 100, "egaccuracy : اختبار 1")
catch
        see "egaccuracy : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egaccuracy([1, 1], [0, 0]), 0, "egaccuracy : اختبار 2")
catch
        see "egaccuracy : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egprecision([1, 1, 0], [1, 0, 0], 1), 1, "egprecision : اختبار 1")
catch
        see "egprecision : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egprecision([0, 0], [0, 0], 1), 0, "egprecision : اختبار 2")
catch
        see "egprecision : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egrecall([1, 1, 0], [1, 0, 0], 1), 0.5, "egrecall : اختبار 1")
catch
        see "egrecall : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egrecall([1, 1], [1, 1], 1), 1, "egrecall : اختبار 2")
catch
        see "egrecall : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egf1_score([1, 0], [1, 0], 1), 1, "egf1_score : اختبار 1")
catch
        see "egf1_score : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egf1_score([0, 0], [0, 0], 1), 0, "egf1_score : اختبار 2")
catch
        see "egf1_score : فشل : في اختبار 2" + nl
        err_count++
done

try
        cm = call egconfusion_matrix([1, 0, 1, 0], [1, 0, 1, 0])
        assert_eq(len(cm), 2, "egconfusion_matrix : اختبار 1")
catch
        see "egconfusion_matrix : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(cm[1][1] + cm[2][2], 4, "egconfusion_matrix : اختبار 2")
catch
        see "egconfusion_matrix : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egr2_score([2, 4, 6], [2, 4, 6]), 1, "egr2_score : اختبار 1")
catch
        see "egr2_score : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egr2_score([2, 4, 6], [4, 4, 4]), 0, "egr2_score : اختبار 2")
catch
        see "egr2_score : فشل : في اختبار 2" + nl
        err_count++
done

try
        tts = call egtrain_test_split([[1], [2], [3], [4], [5]], [10, 20, 30, 40, 50], 0.2)
        assert_eq(len(tts), 4, "egtrain_test_split : اختبار 1")
catch
        see "egtrain_test_split : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(tts[1]) + len(tts[2]), 5, "egtrain_test_split : اختبار 2")
catch
        see "egtrain_test_split : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egnormalize([[0, 5, 10]]), [[0, 0.5, 1]], "egnormalize : اختبار 1")
catch
        see "egnormalize : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egnormalize([[7, 7, 7]]), [[0, 0, 0]], "egnormalize : اختبار 2")
catch
        see "egnormalize : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egstandardize([[4, 4, 4]]), [[0, 0, 0]], "egstandardize : اختبار 1")
catch
        see "egstandardize : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egstandardize([[1, 2, 3]])[1]), 3, "egstandardize : اختبار 2")
catch
        see "egstandardize : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egone_hot_encode(["a", "b"]), [[1, 0], [0, 1]], "egone_hot_encode : اختبار 1")
catch
        see "egone_hot_encode : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egone_hot_encode(["x", "x", "y"])), 3, "egone_hot_encode : اختبار 2")
catch
        see "egone_hot_encode : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egmanhattan_distance([1, 2], [4, 6]), 7, "egmanhattan_distance : اختبار 1")
catch
        see "egmanhattan_distance : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egmanhattan_distance([5, 5], [5, 5]), 0, "egmanhattan_distance : اختبار 2")
catch
        see "egmanhattan_distance : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egcosine_similarity([1, 0], [1, 0]), 1, "egcosine_similarity : اختبار 1")
catch
        see "egcosine_similarity : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egcosine_similarity([0, 0], [1, 1]), 0, "egcosine_similarity : اختبار 2")
catch
        see "egcosine_similarity : فشل : في اختبار 2" + nl
        err_count++
done

try
        cv_res = call egcross_validation([[1, 2], [2, 3], [3, 4], [4, 5]], [0, 0, 1, 1], 2)
        assert_eq(len(cv_res), 2, "egcross_validation : اختبار 1")
catch
        see "egcross_validation : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(islist(cv_res), 1, "egcross_validation : اختبار 2")
catch
        see "egcross_validation : فشل : في اختبار 2" + nl
        err_count++
done

try
        gs_res = call eggrid_search([[1], [2]], [0, 1], [["lr"=0.01], ["lr"=0.1]])
        assert_eq(gs_res["best_score"] >= 0, true, "eggrid_search : اختبار 1")
catch
        see "eggrid_search : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(gs_res["best_score"] <= 100, true, "eggrid_search : اختبار 2")
catch
        see "eggrid_search : فشل : في اختبار 2" + nl
        err_count++
done

# ==========================================
# Section 7 — Deep Learning (dl) Functions
# ==========================================

try
        p_res = call egtrain_perceptron([[0, 0], [1, 1]], [0, 1], 0.1, 2)
        assert_eq(len(p_res["w"]), 2, "egtrain_perceptron : اختبار 1")
catch
        see "egtrain_perceptron : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(isnumber(p_res["b"]), 1, "egtrain_perceptron : اختبار 2")
catch
        see "egtrain_perceptron : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egrelu(5), 5, "egrelu : اختبار 1")
catch
        see "egrelu : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egrelu(-3), 0, "egrelu : اختبار 2")
catch
        see "egrelu : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egsigmoid(0), 0.5, "egsigmoid : اختبار 1")
catch
        see "egsigmoid : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egsigmoid(10) > 0.99, true, "egsigmoid : اختبار 2")
catch
        see "egsigmoid : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egtanh(0), 0, "egtanh : اختبار 1")
catch
        see "egtanh : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egtanh(10) > 0.99, true, "egtanh : اختبار 2")
catch
        see "egtanh : فشل : في اختبار 2" + nl
        err_count++
done

try
        sm_res = call egsoftmax([1, 1])
        assert_eq(len(sm_res), 2, "egsoftmax : اختبار 1")
catch
        see "egsoftmax : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(sm_res[1], 0.5, "egsoftmax : اختبار 2")
catch
        see "egsoftmax : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egleaky_relu(4, 0.01), 4, "egleaky_relu : اختبار 1")
catch
        see "egleaky_relu : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egleaky_relu(-10, 0.1), -1, "egleaky_relu : اختبار 2")
catch
        see "egleaky_relu : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egelu(3), 3, "egelu : اختبار 1")
catch
        see "egelu : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egelu(0), 0, "egelu : اختبار 2")
catch
        see "egelu : فشل : في اختبار 2" + nl
        err_count++
done

try
        d_layer = call egDense(2, 3, "relu")
        assert_eq(d_layer["type"], "dense", "egDense : اختبار 1")
catch
        see "egDense : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(d_layer["bias"]), 3, "egDense : اختبار 2")
catch
        see "egDense : فشل : في اختبار 2" + nl
        err_count++
done

try
        fwd_out = call egforward(d_layer, [[1, 2]])
        assert_eq(len(fwd_out), 1, "egforward : اختبار 1")
catch
        see "egforward : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(fwd_out[1]), 3, "egforward : اختبار 2")
catch
        see "egforward : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egmse_loss([1, 2], [1, 2]), 0, "egmse_loss : اختبار 1")
catch
        see "egmse_loss : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egmse_loss([1, 3], [1, 1]), 2, "egmse_loss : اختبار 2")
catch
        see "egmse_loss : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egbinary_crossentropy([1], [1]) = 0, true, "egbinary_crossentropy : اختبار 1")
catch
        see "egbinary_crossentropy : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(isnumber(call egbinary_crossentropy([0.5], [0.5])), 1, "egbinary_crossentropy : اختبار 2")
catch
        see "egbinary_crossentropy : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(isnumber(call egcategorical_crossentropy([[1, 0]], [[0.9, 0.1]])), 1, "egcategorical_crossentropy : اختبار 1")
catch
        see "egcategorical_crossentropy : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egcategorical_crossentropy([[1, 0]], [[1, 0.5]]) = 0, true, "egcategorical_crossentropy : اختبار 2")
catch
        see "egcategorical_crossentropy : فشل : في اختبار 2" + nl
        err_count++
done

try
        sgd_w = call egsgd([[10]], [[2]], 0.5)
        assert_eq(sgd_w, [[9]], "egsgd : اختبار 1")
catch
        see "egsgd : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egsgd([[5, 5]], [[0, 1]], 1), [[5, 4]], "egsgd : اختبار 2")
catch
        see "egsgd : فشل : في اختبار 2" + nl
        err_count++
done

try
        adm_res = call egadam([[1]], [[0.1]], [[0]], [[0]], 1, 0.01, 0.9, 0.999, 1e-8)
        assert_eq(len(adm_res), 3, "egadam : اختبار 1")
catch
        see "egadam : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(islist(adm_res[1]), 1, "egadam : اختبار 2")
catch
        see "egadam : فشل : في اختبار 2" + nl
        err_count++
done

try
        seq_m = call egSequential()
        assert_eq(seq_m["type"], "sequential", "egSequential : اختبار 1")
catch
        see "egSequential : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(seq_m["layers"]), 0, "egSequential : اختبار 2")
catch
        see "egSequential : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egadd(seq_m, call egDense(2, 2, "relu"))
        assert_eq(len(seq_m["layers"]), 1, "egadd : اختبار 1")
catch
        see "egadd : فشل : في اختبار 1" + nl
        err_count++
done

try
        call egadd(seq_m, call egDense(2, 1, "sigmoid"))
        assert_eq(len(seq_m["layers"]), 2, "egadd : اختبار 2")
catch
        see "egadd : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egcompile(seq_m, "sgd", "mse_loss")
        assert_eq(seq_m["optimizer"], "sgd", "egcompile : اختبار 1")
catch
        see "egcompile : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(seq_m["loss"], "mse_loss", "egcompile : اختبار 2")
catch
        see "egcompile : فشل : في اختبار 2" + nl
        err_count++
done

try
        call egfit(seq_m, [[1, 2]], [[1]], 10, 0.01)
        assert_eq(1, 1, "egfit : اختبار 1")
catch
        see "egfit : فشل : في اختبار 1" + nl
        err_count++
done

try
        call egfit(seq_m, [[0, 1]], [[0]], 10, 0.01)
        assert_eq(1, 1, "egfit : اختبار 2")
catch
        see "egfit : فشل : في اختبار 2" + nl
        err_count++
done

try
        pr_out = call egpredict(seq_m, [[1, 2]])
        assert_eq(len(pr_out), 1, "egpredict : اختبار 1")
catch
        see "egpredict : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egpredict(seq_m, [[0, 1], [1, 1]])), 2, "egpredict : اختبار 2")
catch
        see "egpredict : فشل : في اختبار 2" + nl
        err_count++
done

try
        c2d = call egConv2D(8, 3, "relu")
        assert_eq(c2d["type"], "conv2d", "egConv2D : اختبار 1")
catch
        see "egConv2D : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(c2d["filters"], 8, "egConv2D : اختبار 2")
catch
        see "egConv2D : فشل : في اختبار 2" + nl
        err_count++
done

try
        mp2d = call egMaxPooling2D(2)
        assert_eq(mp2d["type"], "maxpool2d", "egMaxPooling2D : اختبار 1")
catch
        see "egMaxPooling2D : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(mp2d["pool_size"], 2, "egMaxPooling2D : اختبار 2")
catch
        see "egMaxPooling2D : فشل : في اختبار 2" + nl
        err_count++
done

try
        fl_l = call egFlatten()
        assert_eq(fl_l["type"], "flatten", "egFlatten : اختبار 1")
catch
        see "egFlatten : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(islist(fl_l), 1, "egFlatten : اختبار 2")
catch
        see "egFlatten : فشل : في اختبار 2" + nl
        err_count++
done

try
        srnn = call egSimpleRNN(16, "tanh")
        assert_eq(srnn["type"], "simplernn", "egSimpleRNN : اختبار 1")
catch
        see "egSimpleRNN : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(srnn["units"], 16, "egSimpleRNN : اختبار 2")
catch
        see "egSimpleRNN : فشل : في اختبار 2" + nl
        err_count++
done

try
        lstm_l = call egLSTM(32)
        assert_eq(lstm_l["type"], "lstm", "egLSTM : اختبار 1")
catch
        see "egLSTM : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(lstm_l["units"], 32, "egLSTM : اختبار 2")
catch
        see "egLSTM : فشل : في اختبار 2" + nl
        err_count++
done

try
        xav = call egxavier_init([2, 2])
        assert_eq(len(xav), 2, "egxavier_init : اختبار 1")
catch
        see "egxavier_init : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(xav[1]), 2, "egxavier_init : اختبار 2")
catch
        see "egxavier_init : فشل : في اختبار 2" + nl
        err_count++
done

try
        he_v = call eghe_init([2, 3])
        assert_eq(len(he_v), 2, "eghe_init : اختبار 1")
catch
        see "eghe_init : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(he_v[1]), 3, "eghe_init : اختبار 2")
catch
        see "eghe_init : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egdropout(10, 0), 10, "egdropout : اختبار 1")
catch
        see "egdropout : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(isnumber(call egdropout(10, 0.5)), 1, "egdropout : اختبار 2")
catch
        see "egdropout : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egbatch_norm([5, 5, 5]), [0, 0, 0], "egbatch_norm : اختبار 1")
catch
        see "egbatch_norm : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egbatch_norm([1, 2, 3])), 3, "egbatch_norm : اختبار 2")
catch
        see "egbatch_norm : فشل : في اختبار 2" + nl
        err_count++
done

# ==========================================
# Section 8 — NLP Functions
# ==========================================

try
        assert_eq(call egword_tokenize("Hello, World!"), ["hello", "", "world", ""], "egword_tokenize : اختبار 1")
catch
        see "egword_tokenize : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egword_tokenize("A B"), ["a", "b"], "egword_tokenize : اختبار 2")
catch
        see "egword_tokenize : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egsentence_tokenize("Hi. How are you?"), ["Hi.", "How are you?"], "egsentence_tokenize : اختبار 1")
catch
        see "egsentence_tokenize : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egsentence_tokenize("One. Two!")), 2, "egsentence_tokenize : اختبار 2")
catch
        see "egsentence_tokenize : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egchar_tokenize("a b"), ["a", "b"], "egchar_tokenize : اختبار 1")
catch
        see "egchar_tokenize : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egchar_tokenize("hi"), ["h", "i"], "egchar_tokenize : اختبار 2")
catch
        see "egchar_tokenize : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call eglowercase("HELLO"), "hello", "eglowercase : اختبار 1")
catch
        see "eglowercase : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call eglowercase("RingLang"), "ringlang", "eglowercase : اختبار 2")
catch
        see "eglowercase : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egremove_punctuation("hi!"), "hi", "egremove_punctuation : اختبار 1")
catch
        see "egremove_punctuation : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egremove_punctuation("a,b.c"), "abc", "egremove_punctuation : اختبار 2")
catch
        see "egremove_punctuation : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egremove_numbers("a1b2"), "ab", "egremove_numbers : اختبار 1")
catch
        see "egremove_numbers : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egremove_numbers("2026"), "", "egremove_numbers : اختبار 2")
catch
        see "egremove_numbers : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egremove_whitespace("  hi  "), "hi", "egremove_whitespace : اختبار 1")
catch
        see "egremove_whitespace : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egremove_whitespace(" ok "), "ok", "egremove_whitespace : اختبار 2")
catch
        see "egremove_whitespace : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egremove_stopwords(["the", "cat", "is", "fast"]), ["cat", "fast"], "egremove_stopwords : اختبار 1")
catch
        see "egremove_stopwords : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egremove_stopwords(["and", "or"]), [], "egremove_stopwords : اختبار 2")
catch
        see "egremove_stopwords : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egstem("playing"), "play", "egstem : اختبار 1")
catch
        see "egstem : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egstem("go"), "go", "egstem : اختبار 2")
catch
        see "egstem : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call eglemmatize("went"), "go", "eglemmatize : اختبار 1")
catch
        see "eglemmatize : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call eglemmatize("cats"), "cat", "eglemmatize : اختبار 2")
catch
        see "eglemmatize : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egnormalize_text("The cats are running!"), ["cat", "runn"], "egnormalize_text : اختبار 1")
catch
        see "egnormalize_text : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egnormalize_text("Hello 123")), 1, "egnormalize_text : اختبار 2")
catch
        see "egnormalize_text : فشل : في اختبار 2" + nl
        err_count++
done

try
        wc = call egword_count("a b a")
        assert_eq(wc["a"], 2, "egword_count : اختبار 1")
catch
        see "egword_count : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(wc["b"], 1, "egword_count : اختبار 2")
catch
        see "egword_count : فشل : في اختبار 2" + nl
        err_count++
done

try
        tf_r = call egtf("a a")
        assert_eq(tf_r["a"], 1, "egtf : اختبار 1")
catch
        see "egtf : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(islist(tf_r), 1, "egtf : اختبار 2")
catch
        see "egtf : فشل : في اختبار 2" + nl
        err_count++
done

try
        idf_r = call egidf(["cat dog", "cat bird"])
        assert_eq(islist(idf_r), 1, "egidf : اختبار 1")
catch
        see "egidf : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(idf_r), 3, "egidf : اختبار 2")
catch
        see "egidf : فشل : في اختبار 2" + nl
        err_count++
done

try
        tfidf_r = call egtfidf(["hello world", "hello ring"])
        assert_eq(len(tfidf_r), 2, "egtfidf : اختبار 1")
catch
        see "egtfidf : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(islist(tfidf_r[1]), 1, "egtfidf : اختبار 2")
catch
        see "egtfidf : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egmost_frequent("x x x y", 1), ["x"], "egmost_frequent : اختبار 1")
catch
        see "egmost_frequent : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egmost_frequent("one two three", 2)), 2, "egmost_frequent : اختبار 2")
catch
        see "egmost_frequent : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egjaccard_similarity("a b", "a b") > 0, true, "egjaccard_similarity : اختبار 1")
catch
        see "egjaccard_similarity : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egjaccard_similarity("a", "b"), 0, "egjaccard_similarity : اختبار 2")
catch
        see "egjaccard_similarity : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egnlp_euclidean_distance("a", "a"), 0, "egnlp_euclidean_distance : اختبار 1")
catch
        see "egnlp_euclidean_distance : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egnlp_euclidean_distance("a", "b") > 0, true, "egnlp_euclidean_distance : اختبار 2")
catch
        see "egnlp_euclidean_distance : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egnlp_manhattan_distance("a", "a"), 0, "egnlp_manhattan_distance : اختبار 1")
catch
        see "egnlp_manhattan_distance : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egnlp_manhattan_distance("a", "b") > 0, true, "egnlp_manhattan_distance : اختبار 2")
catch
        see "egnlp_manhattan_distance : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egnlp_one_hot_encode(["a", "b"], ["a", "b"]), [[1, 0], [0, 1]], "egnlp_one_hot_encode : اختبار 1")
catch
        see "egnlp_one_hot_encode : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(call egnlp_one_hot_encode(["a"], ["a", "b"])[1]), 2, "egnlp_one_hot_encode : اختبار 2")
catch
        see "egnlp_one_hot_encode : فشل : في اختبار 2" + nl
        err_count++
done

try
        bow_r = call egbag_of_words(["cat dog", "cat"])
        assert_eq(len(bow_r), 2, "egbag_of_words : اختبار 1")
catch
        see "egbag_of_words : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(bow_r[1]), 2, "egbag_of_words : اختبار 2")
catch
        see "egbag_of_words : فشل : في اختبار 2" + nl
        err_count++
done

try
        nb_t = call egtrain_naive_bayes(["good day", "bad day"], ["pos", "neg"])
        assert_eq(len(nb_t["classes"]), 2, "egtrain_naive_bayes : اختبار 1")
catch
        see "egtrain_naive_bayes : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(len(nb_t["vocab"]) > 0, true, "egtrain_naive_bayes : اختبار 2")
catch
        see "egtrain_naive_bayes : فشل : في اختبار 2" + nl
        err_count++
done

try
        pred_t = call egpredict_text(nb_t, "good day")
        assert_eq(isstring(pred_t), 1, "egpredict_text : اختبار 1")
catch
        see "egpredict_text : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(pred_t != "", true, "egpredict_text : اختبار 2")
catch
        see "egpredict_text : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egsentiment_analysis("this is great and amazing"), "positive", "egsentiment_analysis : اختبار 1")
catch
        see "egsentiment_analysis : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egsentiment_analysis("this is terrible and bad"), "negative", "egsentiment_analysis : اختبار 2")
catch
        see "egsentiment_analysis : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(len(call egtext_summarization("First sentence here. Second sentence here. Third sentence here.", 2)) > 0, true, "egtext_summarization : اختبار 1")
catch
        see "egtext_summarization : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egtext_summarization("Short text.", 3), "Short text.", "egtext_summarization : اختبار 2")
catch
        see "egtext_summarization : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call eglanguage_detection("the and is in of"), "english", "eglanguage_detection : اختبار 1")
catch
        see "eglanguage_detection : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call eglanguage_detection("el la de que y"), "spanish", "eglanguage_detection : اختبار 2")
catch
        see "eglanguage_detection : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egspell_check("the"), "the", "egspell_check : اختبار 1")
catch
        see "egspell_check : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(isstring(call egspell_check("teh")), 1, "egspell_check : اختبار 2")
catch
        see "egspell_check : فشل : في اختبار 2" + nl
        err_count++
done

try
        st_r = call egtext_statistics("Hello world. Ring is great.")
        assert_eq(st_r["word_count"], 5, "egtext_statistics : اختبار 1")
catch
        see "egtext_statistics : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(st_r["sentence_count"], 2, "egtext_statistics : اختبار 2")
catch
        see "egtext_statistics : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egis_palindrome("madam"), true, "egis_palindrome : اختبار 1")
catch
        see "egis_palindrome : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egis_palindrome("hello"), false, "egis_palindrome : اختبار 2")
catch
        see "egis_palindrome : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call eganagram_check("listen", "silent"), true, "eganagram_check : اختبار 1")
catch
        see "eganagram_check : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call eganagram_check("cat", "dog"), false, "eganagram_check : اختبار 2")
catch
        see "eganagram_check : فشل : في اختبار 2" + nl
        err_count++
done

# ==========================================
# Section 9 — Utils Functions
# ==========================================

try
        t0 = call egtimer_start()
        assert_eq(isnumber(t0), 1, "egtimer_start : اختبار 1")
catch
        see "egtimer_start : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(t0 > 0, true, "egtimer_start : اختبار 2")
catch
        see "egtimer_start : فشل : في اختبار 2" + nl
        err_count++
done

try
        elapsed = call egtimer_stop(t0)
        assert_eq(elapsed >= 0, true, "egtimer_stop : اختبار 1")
catch
        see "egtimer_stop : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(isnumber(elapsed), 1, "egtimer_stop : اختبار 2")
catch
        see "egtimer_stop : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egmemory_usage(), "Memory usage placeholder", "egmemory_usage : اختبار 1")
catch
        see "egmemory_usage : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(isstring(call egmemory_usage()), 1, "egmemory_usage : اختبار 2")
catch
        see "egmemory_usage : فشل : في اختبار 2" + nl
        err_count++
done

try
        assert_eq(call egprogress_bar(5, 10, 10), "[=====     ] 50%", "egprogress_bar : اختبار 1")
catch
        see "egprogress_bar : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(call egprogress_bar(10, 10, 10), "[==========] 100%", "egprogress_bar : اختبار 2")
catch
        see "egprogress_bar : فشل : في اختبار 2" + nl
        err_count++
done

try
        sh_r = call egshuffle([1, 2, 3, 4])
        assert_eq(len(sh_r), 4, "egshuffle : اختبار 1")
catch
        see "egshuffle : فشل : في اختبار 1" + nl
        err_count++
done

try
        assert_eq(islist(sh_r), 1, "egshuffle : اختبار 2")
catch
        see "egshuffle : فشل : في اختبار 2" + nl
        err_count++
done

see nl + "=== ملخص الاختبارات ===" + nl
see "ناجح: " + pass_count + nl
see "خطأ: " + fail_count + nl
see "فشل (استثناء): " + err_count + nl

func almostEqual(a, b)
    return fabs(a - b) < 0.000001

func test_eq actual, expected

if islist(actual) && islist(expected) && len(actual)=len(expected)
 
    for item=1 to len(actual)
         if(!test_eq(actual[item],expected[item]))
              return 0
         ok
    next
 return 1
elseif  isnumber(actual) &&  isnumber(expected) 
 return almostEqual(actual , expected )

elseif (!islist(actual) && !islist(expected))  

 return  (""+actual = ""+expected)
else
 return  (actual = expected)
ok
end

func assert_eq actual, expected, label
        if test_eq(actual , expected)
                see label + " : ناجح" + nl
                pass_count++
        else
                see label + " : خطأ (المتوقع: "
                see expected
                see " | الفعلي: "
                see actual
                see ")" + nl
                fail_count++
        ok
end

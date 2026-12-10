Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943307;
	b=oSsgxFUonBs4ZVniEfUMS1aRwEweGwqDzVPkQ09lYTZ+Zn3tuQr7wH/n6TOV4Zq13LlL
	 ZiG2HJbPfy6suBLmk7PrWoWjORg+4DbGp1j1mTyV9leBxLcNg14Uk0jK4DsZ501VJQqFV
	 DaPHqGq6ZqQpbGU3iWl3PRoxIcdqMvi9r2MAaxIJ529PgtVNTSKSs0PftlkVl1BcGjYNK
	 cOWd0xKP6DVfx5PDkr/MTHMlZ1tbBLqYGOB2TAkFMgH14S+LEf7Fk4iQGth/BUntUlKgB
	 4y4HHkUpV9m3VJvTvVuOVeJch33LvO7RDkgWOtlA5SUPFvtyZBtjIGbp/xIxhChK4Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wwlJ4Om+d6GzfQaWF8nUCxPxioC4wn0uOr+ss1BVuOo=;
	b=f44obZ+Bcm0Rigp81Ev7GT+z2sOTqhEC34mU2DNqQ6S1M9MmyWIVG7gZ1rukHicUw1c2
	 v4CUyxx14kTB58fGwIqu5iLCNFOVjr7bdk3jv1lhaST9Rf0aiafA5Gc+ySAeS7ITqki+f
	 oDTZdxLUr5XxKORZFnjtxVY1ucBiWGtjA3oSl6IvcptKVBHPIw104+pwWzhbrJn0jn162
	 zxKPR3waHo+CzbG4qSeSK+P0YA2fipMDOt1HP492uOMi+gyud6I98OvZEEiakmVHkGIxK
	 JywTB1X9C25sQ61Fs1KybZlAk65+bpVtyOXVNqwmvHdgswabJPxNTHc53cBlxcKgI6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="R/IOl/Uw";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F67B606A339
	for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 22:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F67B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=R/IOl/Uw
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so794585e9.0
        for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 14:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796943306; x=1797548106; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wwlJ4Om+d6GzfQaWF8nUCxPxioC4wn0uOr+ss1BVuOo=;
        b=R/IOl/UwnvnIhEGbfOhaKIF1QH5NkCl+VJX39KLAACcxTBMBpnScLytqjbk73eeJbu
         A0KPAY/Mg6igTAtIm1uVpnZoGBZ3Y318Nq0CuYlFz+2T+2Ir53T5vT8LKQyjqFHBK2Ps
         MU0I1rNIRSyvu9q3eVYPWXrM7zRhaKqQ48Y7xXwmcR79mZrleac4clq9SF8tr98GI1/h
         NEjYt3kNRXbY0/uyNqS3prYdLoLDTLwUSSGfmhCWTpntYYrphPsA4lWEl5FflC1wCE3y
         KjCgBxR0gSlbx7n/Ij8QzDI2u+wICQbdUDwiADmo9FPUSMVseM0a4XxsRURrAixoRPvw
         ZrAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943306; x=1797548106;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wwlJ4Om+d6GzfQaWF8nUCxPxioC4wn0uOr+ss1BVuOo=;
        b=c6s2onwxVrZErIYFQB89Hdc0iFElOTEFXscYC9USF/wqnidL8vJ4jit4P0y2V4BVDy
         FJ4StuRe05+4pobqrlsBAgmiwy3E+0VVFFpQiSMIXdUwUxBEvTflBG5mes2UN1VwDX5f
         EO8VWZsGzAN3z3AJ2/E/Vz9ZPCqcWiVPA6PkEwYmgGi/Mc6dTelsseYvqo2PDm37JShF
         0ovz1IUd4424gsaQxuAFvu9w2U3Iz6GCZniAT7ojw4rzPmywZDZ7jBFu2iPcQAu+P8a+
         /SqdSFVOrXF2xN0vwIUo8M8AB73fYrrhQzHGL4pCQ21RsfohVB1YKKApUS+U10T9st7Q
         94Sg==
X-Gm-Message-State: APuU4Z+RDwIYCyK13rlJG3i7rdzUa/vkQYQ2viN810kilw6MrBudy46C
	HXEO80KjCCKbkCjdx4Z6PhL6iisRnl+MrwTLSQCqeiBwFATzAX6SrxRwD7BeDSRCsXk=
X-Gm-Gg: AZFdTZcyWpM1DkvMDUkFTGsfS3lPTf/tPzWnI79LkwB+nVh0mxphPJq4lqEH1cyFvgH
	Zj34lMaFMruAcZLwAL3iRQ/jxi7k9OZqyogMVJ34MorCnaTyMXHEWwMH8C1yfzKuAZZ5xjD8swd
	S0sPH1ETl90yT8vLfkTc4S4v0vOWLdZcgAveYZnm3eNOeUbmt0xktB6pqlTI2656QvgA8uhS6dM
	UJaawZf08CnXWjfZuwriKaS8xkca/YTwFFJ9kUtjb2GaizcsMnRnoaSItqYSE5jaHQh+4RPAGYV
	wCSRV1k8CtZO6Sn/Oex1iAEvZz77PjUpZYinsH1sH/VSz8yxzxvI71b8qlfGGTf7V4I6dB+DCzF
	UhD+jz7M3+YyPCnsWJHrD5NKcpUQaLBF6yPb7dqFtZ0sFp4LcB96Y4yJ7pwW9GBZCN/EW1orMVi
	8zjHDMIpwxqT+8GUIxnfOeboSBRIrQeY4m6ofMoXRa6OR9h/N7BfkCIYPDpUqSQQMRMr4f5c+oD
	fw6Blm5Wx/HFuL/6j0DJqlu4M9UgwArL1MxBsiqVOA2M2h8uHif/AL8ECpf6qOsSaXYqQ1CFrMA
	dSC8VCGgWDwos8PZDFBKdcfYF65dMZh7Gc0wSM2fEFRXia4rWH3sUxHvtidyRI+HWh+TQ3Ht65c
	Ucsd/YADNX8FS9y+aQQ==
X-Received: by 2002:a05:600c:55c7:b0:4a1:d291:d863 with SMTP id 5b1f17b1804b1-4bc28324e9dmr8384215e9.4.1796943305678;
        Thu, 10 Dec 2026 14:55:05 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e342fc2ea4sm1194207f8f.54.2026.12.10.14.55.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:55:05 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	Martin Wilck <mwilck@suse.com>
Subject: [PATCH v4 5/5] libmultipath: maybe_unmangle_wwid(): unmangle repeatedly
Date: Thu, 10 Dec 2026 23:54:55 +0100
Message-ID: <20261210225456.142668-6-mwilck@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210225456.142668-1-mwilck@suse.com>
References: <20261210225456.142668-1-mwilck@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libdm unmangles UUIDs when reading them from the kernel, and rejects
UUIDs containing "\x5cx". Leaving \xHH sequences in the WWID thus causes
mismatches between map and path WWIDs, or map creation failures.
Unmangle until no \xHH sequences are left. Every pass shortens the
string, so this terminates.

With this change, all test cases in wwid-unmangle.c pass.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Martin Wilck <mwilck@suse.com>
---
 libmultipath/discovery.c | 38 ++++++++++++++++++++++++++++++++++++++
 tests/wwid-unmangle.c    | 25 ++++++++++---------------
 2 files changed, 48 insertions(+), 15 deletions(-)

diff --git a/libmultipath/discovery.c b/libmultipath/discovery.c
index 2d6e6c5..7aaf766 100644
--- a/libmultipath/discovery.c
+++ b/libmultipath/discovery.c
@@ -81,6 +81,30 @@ static char unmangled_char(int c)
 	return (c & 0x80) || isprint(c) ? c : '_';
 }
 
+/*
+ * Decode all valid \xHH sequences in s, in place.
+ * Returns the number of decoded sequences.
+ */
+static int unmangle_in_place(char *s)
+{
+	const char *src, *end = s + strlen(s);
+	char *dst;
+	int c, n = 0;
+
+	for (src = dst = s; *src; src++, dst++) {
+		c = parse_mangle_seq(src, end);
+		if (c == -1) {
+			*dst = *src;
+			continue;
+		}
+		*dst = unmangled_char(c);
+		src += 3;
+		n++;
+	}
+	*dst = '\0';
+	return n;
+}
+
 size_t maybe_unmangle_wwid(char new_wwid[WWID_SIZE], const char *wwid)
 {
 	char buf[WWID_SIZE], *dst;
@@ -153,6 +177,20 @@ repeat:
 	}
 
 	*dst = '\0';
+
+	/*
+	 * The WWID may have been mangled more than once, e.g. if the device's
+	 * WWID contained a \xHH sequence, which sg_inq mangles to \x5cxHH.
+	 * Such sequences must be strictly avoided in WWIDs used by multipathd,
+	 * because libdm mangling/unmangling will modify them, and because
+	 * libdm rejects "\x5cx" right away. Therefore unmangle until no \xHH
+	 * sequences are left. This terminates, because every pass shortens
+	 * the string by at least 3 characters.
+	 */
+	if (!bad && !invalid && mangled)
+		while (unmangle_in_place(buf) > 0)
+			;
+
 	/*
 	 * 1. If we found an invalid character, it can't be mangled by udev,
 	 *    use original WWID.
diff --git a/tests/wwid-unmangle.c b/tests/wwid-unmangle.c
index da4b4c9..1ba3fd5 100644
--- a/tests/wwid-unmangle.c
+++ b/tests/wwid-unmangle.c
@@ -255,8 +255,6 @@ static void test_wwid_unmangle_05(void **state)
 	const char *const expected = "wwid with mangled space";
 	size_t res;
 
-	skip();
-
 	will_return_int(__wrap_check_wwids_file, 1);
 	will_return_int(__wrap_check_wwids_file, 1);
 	res = maybe_unmangle_wwid(wwid_buf, wwid);
@@ -272,8 +270,6 @@ static void test_wwid_unmangle_06(void **state)
 	const char *const expected = "wwid with\\mangled backslash";
 	size_t res;
 
-	skip();
-
 	will_return_int(__wrap_check_wwids_file, 1);
 	will_return_int(__wrap_check_wwids_file, 1);
 	res = maybe_unmangle_wwid(wwid_buf, wwid);
@@ -767,7 +763,7 @@ static void test_mangle_hex_01(void **state)
 			[SCSI_ID_MANGLE] = { "X\\x3bY", "X;Y" },
 		}
 	};
-	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
+	run_mangle_test(&t, 0);
 }
 
 /* \xHH sequences encoding a UTF-8 character */
@@ -781,7 +777,7 @@ static void test_mangle_hex_02(void **state)
 			[SCSI_ID_MANGLE] = { "X\\xe2\\x86\\x92Y", "X→Y" },
 		}
 	};
-	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
+	run_mangle_test(&t, 0);
 }
 
 /* \xHH sequence encoding an unprintable character */
@@ -795,7 +791,7 @@ static void test_mangle_hex_03(void **state)
 			[SCSI_ID_MANGLE] = { "X\\x09Y", "X_Y" },
 		}
 	};
-	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
+	run_mangle_test(&t, 0);
 }
 
 /* \xHH sequence that has been mangled several times */
@@ -809,8 +805,7 @@ static void test_mangle_hex_04(void **state)
 			[SCSI_ID_MANGLE] = { "X\\x5cx5cx3bY", "X;Y" },
 		}
 	};
-	run_mangle_test(&t, SKIP(NO_MANGLE) | SKIP(SG_INQ_MANGLE) |
-				    SKIP(SCSI_ID_MANGLE));
+	run_mangle_test(&t, 0);
 }
 
 /* illegal ASCII and UTF-8 characters */
@@ -838,7 +833,7 @@ static void test_mangle_combo_02(void **state)
 			[SCSI_ID_MANGLE] = { "X_Y\\x3bZ", "X_Y;Z" },
 		}
 	};
-	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
+	run_mangle_test(&t, 0);
 }
 
 /* illegal ASCII character after \xHH sequence */
@@ -852,7 +847,7 @@ static void test_mangle_combo_03(void **state)
 			[SCSI_ID_MANGLE] = { "X\\x3bY_Z", "X;Y_Z" },
 		}
 	};
-	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
+	run_mangle_test(&t, 0);
 }
 
 /* UTF-8 character before \xHH sequence */
@@ -866,7 +861,7 @@ static void test_mangle_combo_04(void **state)
 			[SCSI_ID_MANGLE] = { "X→Y\\x3bZ", "X→Y;Z" },
 		}
 	};
-	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
+	run_mangle_test(&t, 0);
 }
 
 /* UTF-8 character after \xHH sequence */
@@ -880,7 +875,7 @@ static void test_mangle_combo_05(void **state)
 			[SCSI_ID_MANGLE] = { "X\\x3bY→Z", "X;Y→Z" },
 		}
 	};
-	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
+	run_mangle_test(&t, 0);
 }
 
 /* illegal ASCII, UTF-8 character, and \xHH sequence */
@@ -894,7 +889,7 @@ static void test_mangle_combo_06(void **state)
 			[SCSI_ID_MANGLE] = { "X→Y_Z\\x3b", "X→Y_Z;" },
 		}
 	};
-	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
+	run_mangle_test(&t, 0);
 }
 
 /* \xHH sequence, UTF-8 character, and illegal ASCII */
@@ -908,7 +903,7 @@ static void test_mangle_combo_07(void **state)
 			[SCSI_ID_MANGLE] = { "X\\x3bY→Z_", "X;Y→Z_" },
 		}
 	};
-	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
+	run_mangle_test(&t, 0);
 }
 
 static int test_wwid_mangle_unmangle(void)
-- 
2.56.1


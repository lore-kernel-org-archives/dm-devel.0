Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637005;
	b=EmMOcuqJ3JDhYWKP3WFZ3nJdajMNQhsQYhxVqqraaynUjklCuah6X570x+YJ1uG7DJRM
	 9bC9/FTeKTBnVRfjDP88WzIe7HN8XsR4eDTydi2MykVrm7mVJgWm8PKf6/FaVk5511jTY
	 /NLyx0M47hPknpubP3BULbny7ijAkmRpmxwA4nLElqWWnfbMrrWO/JQXafcbsPcYqeXD+
	 cXdRX+6zrgpy4H6N2OayDjFcFku7dXPgr9wQfkp7Du5YHoSpEfNw6HmGTzBU0J16yJNad
	 bf2jJr+ZKtMWX3Isi9uATqnw5cWV2AZB/BKQXFd0ZsVXT2csDWVlp231vpEzkInd8iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rVCr8EbzeVdiBWIZAT4P5ykZMFSUfhGoUpfDeb6Gi9c=;
	b=JDNIY+pufgTaXH98oSM30mP9+aNamdBkVs5kigmfZ6IAoqfwxMy0+5SIItkddHc9nE+m
	 yyMVjye/MxqKm06mqAp4Rkrdat3jzAnt6ejg9tXR4Ve8HtXyWdPAQiMYqGFocf3qoqtL7
	 cTq2aRXW+rOLUUVdhbvseh/iQqtnsXiiiay2DRLB8iyqyLnndQ7EZfN3YHFC9FYrIGCVw
	 jnUziUCMDydAoOJmsu7Qdn2cJ2pi5+w/FXd4pG/20xKtM6iA888hRIl+E4eSY/2s05LJl
	 XGURTc3x839Y8OnScvLgfsOlOoglQa7etwXxDS5UU8XZVcZ+s8wP4xNAkLGdZFgrGVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=diDynQ1Z;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2EB606A32D
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 23:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D2EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=diDynQ1Z
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so21456245e9.2
        for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797637004; x=1798241804; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rVCr8EbzeVdiBWIZAT4P5ykZMFSUfhGoUpfDeb6Gi9c=;
        b=diDynQ1ZDGS8tL1YnjOz7ZRfagfO5C46ZgVODopDz+7Pein0Bqwlikvc8ZOjsQwwln
         pdMiCYWx/1dGQEjZGjaWCK7pJOGW05lmNZeW2yd5KknkDsHfyNvs5Xmra1DtqnHCIQnB
         5cPdaK75LBPIikMc6G4W/VVhTpY/RH7Z3xhE7clm793JR/XtB/n4L1akZCxOuu/jPyr+
         WV1IpNhBqinYXWOcssytwAmSpvYPtPqdKoSDOaazCUCxlnYANEXKzhLrxGln6f5o1dd5
         C45yP/rOILIjpI7HAIOShOeBX8dbFTtAbe9+3HCKeXGjghgOjgP7iWHmplClfeDLc7+N
         DDaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797637004; x=1798241804;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVCr8EbzeVdiBWIZAT4P5ykZMFSUfhGoUpfDeb6Gi9c=;
        b=zx78FpmGUb7QUWGHOZ8FJM+GE0wPzWQZx4gbi2SgFyW60p8U5ofD8WoMIv8S3B0VmB
         cZWjr6yOK9gdVbFiq6UB6TjHqBHomfPS48K8Ra300B8VvOa4PTodiK/4wUgjPWU7O8Tf
         PrHWti+TDBQUyp+y3K3KD/y3lNTSQLevBM6wZ0eiCs1++9S/mCeaXv6duv/I/1gTufC/
         OjSoD4dZZ7bSqwpZ0gbQpnyBFiD8LcQEhb4RM25quCcxeWYy64/akqFiK9cxZKjfGvp6
         9WUkmCPmoVO5UWiq+T6jp8BCsmSnqgFcSv+UnPYQI0yh8js/a4H08rB6/D+WI4ipa6Dq
         1Q2g==
X-Forwarded-Encrypted: i=1; AL+hErHaP6mDpe4ZmRDfV9dwOHcodtltm+JiIMKRIR64CBz4rMwrHFhmCu9tZjuGWo2uU7kLUAbLXidAIg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE/4SMVB/wuqGDp6CJPAnQSK3/Ku3Sy0cygNVKRyf3EzVJ98eUH
	xRz3oJVh7F8zNeVnwNDwDAwfLt2VhFq0fQYjfj8+Kv9xw1h1hjfRJSIaZw48nv3yiEU/QoERqh4
	uWcNuoMw=
X-Gm-Gg: AZFdTZcsi1jcPFXfdD5UD3MraoYOrbU7KNTXAP79h2UfSrTdXfC6sOdVu4QY7G2R5Uv
	pNinBRFIAsYODST48Zbn2ftO5P1+jhlSFANpBsqPWXZKD0kqZAoXgGq61GZ1Gn6uGgTnbPkR8fH
	Sdck+y0movBsyLzp3/JvE7wNM4wIeKKyvwDDL7YhhGk+FR818JpNeJe7PwMn0cEG+at+fdyj+5p
	h8iya3iMjHe55FL2yQLvi5lGWHVQeR1MMtUvXDCri9qhjf9xCslkiirh507OpxD5/0vds2vbNwp
	qQ5aeixKihHWsQFU/IItCvJHsJwOOuCWt1saE71n1D+hHlNQhZIqLnnKXiuyKTqFDvxfRP1JFqH
	uROWxiOII6iVzG7blRSNk3mIoj4K5GxTtsOJXIZwGSztOcIOhHytIjJlHZz0XT8b51bhSipv8oW
	hgU37htqWD8UA3lJZa+RDWDz0dYu090jwYc8udNwgnEKENJV/O/3nAkSr7JZAwwtspxaQbu97eO
	hrkrYS2s3MxGEdVgvk34qGsGteOd9ZSwp8KnYssZ0QrMKmKX8nlEay9ljnu51GNhmXbALlCyr67
	5u9fMuTqI6bqRMZUzHm7dsRDytrsJLHAy1iC1w2T4ttXq+5VQuwOyTSW9OYP+Q8QqL6f0dM0gAF
	cWr4WG9cqkO0sRuTKajidLo1GDzyEGX3OLCDnc6hPSQR4TeuBvwiWhGfijW7L
X-Received: by 2002:a05:600c:3515:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bd9e0bb2f6mr151195955e9.18.1797637003822;
        Fri, 18 Dec 2026 15:36:43 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bda3704aaasm104524725e9.1.2026.12.18.15.36.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 15:36:43 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Martin Wilck <mwilck@suse.com>,
	dm-devel@lists.linux.dev
Subject: [PATCH v5 5/5] libmultipath: maybe_unmangle_wwid(): unmangle repeatedly
Date: Sat, 19 Dec 2026 00:36:22 +0100
Message-ID: <20261218233626.584268-6-mwilck@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218233626.584268-1-mwilck@suse.com>
References: <20261218233626.584268-1-mwilck@suse.com>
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
Reviewed-by: Benjamin Marzinski <bmarzins@redhat.com>
---
 libmultipath/discovery.c | 38 ++++++++++++++++++++++++++++++++++++++
 tests/wwid-unmangle.c    | 25 ++++++++++---------------
 2 files changed, 48 insertions(+), 15 deletions(-)

diff --git a/libmultipath/discovery.c b/libmultipath/discovery.c
index 4af5215..70c25a1 100644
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
@@ -131,6 +155,20 @@ size_t maybe_unmangle_wwid(char new_wwid[WWID_SIZE], const char *wwid)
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
+	if (!bad && mangled)
+		while (unmangle_in_place(buf) > 0)
+			;
+
 	/*
 	 * 1. If an invalid mangle sequence was found, all bets are off,
 	 *    use original.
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


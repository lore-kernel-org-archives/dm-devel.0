Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224373;
	b=n8AWtLtyB2UbgN6uFNd464VdXEeo0ltyfuai/TVWCEGUhteuIrOtxvpQi3VylW8RjZFX
	 HprLNlBUUDjrDEOCOIto6RIthZKlHabhbNR62sTiKHZMzWa+UPld6BWvUWfI4+m2ffL5H
	 x7BPO2bF0JQblUHqpYMjLtX3tvC1P4Dhoe3N1qTK8r9cVIC/thhEGd2CtjDJmwnGTS/jE
	 nivWT1oOjC9RPhVqHp784j7W0qL7JgGdglGTWMg2uJclN5PxqvzmlQw1iAdWPkk2rXnmD
	 Gur22ge3kzBdSY8RfwfkY/i2+vpiTFEC7mqcX45uWn2dHSHoHgrXyoquqWYo2GKPS/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=Ct8wgRqLVX2QHdWeQW2wiz1u/pJuD1O6GqAKxUUPwU4=;
	b=IGD2k6oJ5cgBDLJHHVL6Isbh69iDKNHPC0CARIciThEmCpfjttdX1GhNlSN1crZcNn9c
	 SyW7T3+Eyi6TnmULCAXkfSbjyB0yaBrpHGqIePrhS4/HktXo8LHqdmnY/MJG3wrR6CCL5
	 TkA4UrIi3JO7wpJ535I5zalvrCGzqm24lUSRkuDTVSZsIxjfVMlig2mvqqeLuTqj6/2oX
	 q6haJhHFyX0pYK3TE0o4o/cbOHoAW2zdV1V5ML4hq9HOrK4D82hHwJZxFt8fKqHAcpRYG
	 brArDuFTx+x6AHLyuBDhoyeuQRjThwzkdzAWsn7m7SaZvx8+5JNaxXkRYKF97bdDF2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="SjYzkvt/";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6C2606A31A
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 18:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=SjYzkvt/
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so25892855e9.0
        for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 10:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798224370; x=1798829170; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:mail-followup-to
         :message-id:subject:cc:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ct8wgRqLVX2QHdWeQW2wiz1u/pJuD1O6GqAKxUUPwU4=;
        b=SjYzkvt/D65X4dgIOAGnmg0sTLw7UiWKosd45RlLNwX+m/1oZRamjJvtygwFmvr+bm
         we74hSHmG7+qiLtndJ7Sl5ZsUv2KmScxdsbgv5BI6CqK7dZL9uMy4KuMvDt0nfiBvLfC
         r7xx7/vl40/QHysbFA0EY+6cZpxaxcq4Sw7MpFZmcbnhvVX34E5TizdOgVgVdQmEDDjA
         GKfMmL6N32mDhVFTUEGjXXNva5xhU/yER/S0rzhDHGraY8/V+Fo0eDqU3NWZBdpoWMCV
         k8qfn6Bq0ul1Rls39l4kxEwyMEM0g865YBLud8pxrFz1E5zO0U8H0FCmpSLcqVke8v28
         akOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224370; x=1798829170;
        h=content-disposition:content-type:mime-version:mail-followup-to
         :message-id:subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ct8wgRqLVX2QHdWeQW2wiz1u/pJuD1O6GqAKxUUPwU4=;
        b=ZSN/eUl+QxX4wUlJhXivOxfl0F4+/cS36p1d2ME7mYALkELvm3xF+mFYjmEwnLpoKu
         9GXMc1epsckcTWWEmFXeww5+sXOJrAxPxs2fbB+Qek99l0ybDBOfo1gnE+n1PGQWd/Ea
         vqbrBu4ZpuKD0z8H/+N1QpkB+oecHjSJG/eWJioT6qzWDDvrsdBwH06TbgvN/u70UF4L
         if88p/i4dvlhXYb/ZKPT2VRn3UsuctWjYmACjbdU5GH0HZtB0CXBk6WbT8lsVc2Qr675
         jWrl+JbcpijqvcAIBo5cuUCzDG3LY52/eaUGsougiy9TT5GEpC6adIZRzm7UlWdd3eOW
         ZQ8g==
X-Gm-Message-State: AB4q+uGMNcH37CLpi1bYntJKbeq50Dxzf82UlclyU8FQcVkEspqrxDjk
	7lgZ5I7pXA2d+8zG5WHQpVaun1BZkii4kWr8FRWTPu83ZVBJAEnvFkHRXrcgFFjWSmE=
X-Gm-Gg: AZFdTZfgSBCx6eSU9W72ftCeTY9yXF52FHvVq0Ayr+/iYYZxvZNQsfDmrU/iyJ7S2TK
	L03oBgNb3eimpUSVR5u0Yl47kN7ssYstiNmSBlVllgQPwAGlnp0cArEtvZIusTPMqHgI4uXwP2g
	edYpr9UKmP3LLV9gfSrr1cuQiCfw/jlxw32OH2R7KX7TRVcdljWAGrLaX93wGMcMWx4J4WHfLk5
	wfGz5jBmu5gaMCT2ZfGcU+OJB5ZrDLANamv6t8kMjaCOYH38/r1n9nYipn5nyvjLdsgZHonC3Ir
	Y8Dwx8UszSNwH8mDCpOHmwxrp172bPO/8SctWbkUZySJqo35B18T7pZjI1KrdbgijW1qSoeo1rA
	ujZcYNxqZC7kz83ItgUrAjuwe+aywUdxCnG4hGFxVoWCHUBRlQ5FqyjBdnBuzj0yANRjD9v+d/q
	MKSCLtHmrDorsHD9h6sYhxEYXB+sZsZ+9I7gRpkK0VUUSSDGGbQm06kjI7HZulexqJPvaG0ZvrR
	e5ph05CpjUDVQH0pQcSe1qZ6q7rTn2SZJPSGajfCwUa2oMAdJwSNUeFErn6Gf6fpyyXjMpGzyhW
	A7NhxBhApW2p4KSvozO74/ChWFMZvtF/c+z14/2LHcCCwnyYEn5As7lyaZkN0+O4FlDBHZzGiJh
	BFVG/TdDIHGrzB+YEroVz06Cs7QigES7/tysBTbRFSDkb
X-Received: by 2002:a05:600c:310e:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bdcf8cc5f5mr225872975e9.19.1798224370608;
        Fri, 25 Dec 2026 10:46:10 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm418438565e9.2.2026.12.25.10.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:46:10 -0800 (PST)
Date: Fri, 25 Dec 2026 19:46:09 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: linux-block@vger.kernel.org,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: dm-devel@lists.linux.dev
Subject: [RFC PATCH blktests 0/4] test SEEK_DATA and SEEK_HOLE on block
 devices
Message-ID: <cover.1798222590.git.lars.ellenberg@linbit.com>
Mail-Followup-To: linux-block@vger.kernel.org,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	dm-devel@lists.linux.dev
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

These tests cover the kernel series
"[RFC PATCH 0/9] block: support SEEK_DATA and SEEK_HOLE on block devices":
https://lore.kernel.org/all/cover.1798220518.git.lars.ellenberg@linbit.com/

The kernel series is not merged, and review may still change the
interface. I post the tests now so that reviewers of the kernel series
can use them. Please do not merge them before the kernel side is
settled.

1  loop/014: sparse backing file, offset and size limit, stacked loop
   devices, truncated backing file; a small helper program checks that
   the file offset of the backing file does not move
2  dm/004: linear, zero and error targets, stacking, table reload
3  dm/005: dm-thin with discard, snapshot and external origin
4  block/054: memory-backed null_blk with discard, bad blocks and
   write cache

On a kernel without SEEK_DATA support for the device, each test is
skipped.

Testing: all four pass on the kernel series and are skipped on an
unpatched kernel, in an x86_64 qemu guest with KASAN and lockdep
enabled. That guest kernel has no CONFIG_BLK_DEV_ZONED, so the check of
a zoned device in block/054 did not run. The expected output assumes
4 KiB pages; I did not test other page sizes. "make check-parallel"
reports nothing.

The tests and this text were written with Claude Code, an LLM coding
assistant.

Lars Ellenberg (4):
  loop/014: test SEEK_DATA and SEEK_HOLE on loop devices
  dm/004: test SEEK_DATA and SEEK_HOLE on device-mapper devices
  dm/005: test SEEK_DATA and SEEK_HOLE on dm-thin devices
  block/054: test SEEK_DATA and SEEK_HOLE on null_blk devices

 src/.gitignore       |   1 +
 src/Makefile         |   1 +
 src/loop-seek-fpos.c |  68 +++++++++++++++++++++++
 tests/block/054      | 127 ++++++++++++++++++++++++++++++++++++++++++
 tests/block/054.out  |  45 +++++++++++++++
 tests/dm/004         | 128 +++++++++++++++++++++++++++++++++++++++++++
 tests/dm/004.out     |  59 ++++++++++++++++++++
 tests/dm/005         | 104 +++++++++++++++++++++++++++++++++++
 tests/dm/005.out     |  49 +++++++++++++++++
 tests/loop/014       | 103 ++++++++++++++++++++++++++++++++++
 tests/loop/014.out   |  43 +++++++++++++++
 11 files changed, 728 insertions(+)
 create mode 100644 src/loop-seek-fpos.c
 create mode 100755 tests/block/054
 create mode 100644 tests/block/054.out
 create mode 100755 tests/dm/004
 create mode 100644 tests/dm/004.out
 create mode 100755 tests/dm/005
 create mode 100644 tests/dm/005.out
 create mode 100755 tests/loop/014
 create mode 100644 tests/loop/014.out


base-commit: bf3b597fb2a5e600044e2e8bccfeac84e29406a2
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636968;
	b=jPIW6gfhUOGh3d8qw2rgzO6CqlWhLEtWV5/yxPzMGvmr6hUY7vcg126B/TNfzolkpcn/
	 MUzsETwAditWmpCO1G1hC8hNAECsh9YmDJMFXGojRT4u+dwe/vDAykAgHHmhVfN23588Y
	 FLXyTbi6ShQst6gZ7vlduw1SsM1BbunW/s8bhQ0ub2HqG1bBpZltKuWwUrC+0M+ysZLyD
	 wqwXSGMOm7dZ6hBO1O7xdNkZDzQM1rYga/gT1KJwUteFAGthxN6PacTUR6rRNlbtebris
	 wF0nfpSRAvBGqiKcqrdQinNn7/hKiFA89peBS+9NjN54ij0VxEwVxcnYJC3Z2bTatmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XO0MqBirac35EmDAHgKy1Cr8ckoy3XOjFnk9VhoWkLM=;
	b=3ho8vfwn4J6Wd5QkslRZom18GXEaKVqSPhepy62KHoxxGyTtAZvrRrc4Mu07CJPI4hnn
	 6JS4V67K9HALqipP8LARxejRhTqiA4XydcdfZNumwT3rrzPXlcnOzsIp8zQKNTXq1UfyS
	 B8IOxdUKjCLue4dLXYSby9nVTqWb1gkgehZu/4YUY6gkfMfAskpOPoj/fA3ckOaMc62m3
	 Ud58h4fFh7qeTiH0pzJoQfOiI8xXtwN7H5ayahvS2GqiVdMeDDPwQpTu2BlsJQCtY3UkZ
	 i9V6jWBsF7bJnolmIjcpzhGxH1Q9Le4gOWmljrxQzjDuR6a2jhbvOJNA8pICgtkbY7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MDAZSiqG;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5016606A32D
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 23:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5016606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MDAZSiqG
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so22062265e9.2
        for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797636965; x=1798241765; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XO0MqBirac35EmDAHgKy1Cr8ckoy3XOjFnk9VhoWkLM=;
        b=MDAZSiqGg4VhESdr10Pki3WAKYEEvnmZbYCWn+O1xqpS/LtR43n5VruNFtwG5UVPr5
         N0Mdxt3jpLn5ZC2V6FgEMiRBqGfLVkqyHdntzWOkJEe6zMVAIxZ0Ybhb8ozutlnKB0sI
         /dCi3ChAkfoTy3G9JTpXaBRoAC5bM9GoKWrHTM7p7nhVmSB5A9hLEfZw1iieHzEprm2o
         RNKgohVmEvLm1QAxsL0X4RXE2HJtM7O8TupjUr+CKTpfCc2m772Zy6HSRfyk6XltKbsQ
         LO8nZU/6SQX4//S2YY0+sjlkg6OqjonoOdUOt7MuYkYtKE2sFa5W17lbINYRT6zHvvjj
         XjDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797636965; x=1798241765;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XO0MqBirac35EmDAHgKy1Cr8ckoy3XOjFnk9VhoWkLM=;
        b=xAlPJXOOHZSSkvX2w5DGZY5S6yKeQSyGxoz5VwgZlAswS/CRcHw6sapLliQJmuzxhn
         asmcoaeR6jVwF3brhJuoz+aS9p6263TRyu5t7pOB5L/5zO4batWP+F4ywmaXux0xn9Pi
         ZVE4+lny3qO7iyOsgSekqn4HikQCfmQESB1r6KbBsxEXfN3tf7w6ZPhGO0Yhfcd2zTvm
         R0OhEZYxGYebgu28Xb1thoqevKWzPoXVwggC5OC6HlPGqDJp92OZuMFzDekynNGvqcN5
         rjwW+64RrjlCyDUMuupR1D3ZADPYP9DZAAvpEkSrqoTPiGz0Vy/R713mNYHQgIi6cKIT
         neDw==
X-Forwarded-Encrypted: i=1; AL+hErGEX6GEYYotc2ott5JRNJaepUjZ2RWEBspeApT3nhdVkoD3oCTCB7V/Yz4nUb2HGLqzTN+pQxXwZw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHr9fMFTOx2Hr/AYL3+05l6dwYePTwcWF1t7ZVyW1AFHfaZDMHr
	xic3OshC+9ZvYONlLVJkCjzRjmvZho9Q5I7VsJpzzM/2aNL0a4aLK+4t90NSfynn2gU/Rwa1qOx
	X2bU+65g=
X-Gm-Gg: AZFdTZePfUaRjI7KcwdVDoKR83LcOAIwaeq2Az1/j9OOfkUD9Znd9M4ZcskI7NISqd8
	R03P/pYz4Vme+GNVO4zvySkiPjoUxYq2Rk6luldBbU4EeItblc88yY67iN2l51KuL+7AbzSq30A
	pZGOCCYvhUF0UXPefKXIUNIrtfIuMPyrS5GdtuiO/Yu46FlNu1ps2zLvdjsYz2jZd5XhtvzsCja
	IWp4y2hQCftnsEtDPTEy1A+6FfkAcPqhdpHRDbINv39ky1W7K8gEXJzob/EkaibapwLH82nmV6p
	0tPjtJ/8EoovLsw7wYcE1N3Pf1kuNnyC10TH6UOAFwroALEBpwtTqSstljuQws2799rQ8D2oW0U
	bvm0/wGXsoagN/tiMEzN+DMO3kCo64TsO0fFakJ1sQ74GjN774WzUTlGcIA+kgooC7T9/dh3usw
	PPSWsfFekeROdVx8w0I9Za5EbaQ6kTPKc4Q+2kTOSACC+inxaSE5eOJIcjxSe0eZars5OEZdODa
	bGc6tztRZalim4dNEDR500uF+PQZk8unZqqtGelRvhZUgpYNxiTtGfVmlMCZ1M9OrLlGVY1tD4g
	7gP3bc7NcSegBVg+l3DHv38dCUzEJIPw2mohJ7VTji0rxJOXuBzROrf+DyP+MUFRn1pnAj7GwTP
	5ePz+6a2HyrMcLFIhX7FrDUkDCD3JH3LFfxLh8Q==
X-Received: by 2002:a05:600d:3:b0:4bc:290e:3f46 with SMTP id 5b1f17b1804b1-4bd9e0eeb99mr94879425e9.33.1797636964725;
        Fri, 18 Dec 2026 15:36:04 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4eb84ef5ae2sm17623973f8f.34.2026.12.18.15.36.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 15:36:04 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Martin Wilck <mwilck@suse.com>,
	dm-devel@lists.linux.dev
Subject: [PATCH v5 0/5] multipath-tools: unmangle WWIDs if necessary
Date: Sat, 19 Dec 2026 00:35:57 +0100
Message-ID: <20261218233557.584175-1-mwilck@suse.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Recent changes in sg3_utils have changed the way certain WWIDs are presented to
the system. This may lead to maps not being set up or even being destroyed
or removed. Fix this by "unmangling" the WWIDs similar to libdevmapper.

The main part of this series is patch 2/3, it's commit message contains
detailed information. Patch 3 adds tests for the unmangling functionality.
Patch 4 and 5 are new in v4 (see below).

Patch 1 is a small prerequisite.

Comments and questions welcome!
Martin

---
Changes v4 -> v5:

Simplify the logic in 02/05 (Ben Marzinski). Instead of repeating the
loop with the "keep_invalid" flag cleared, simply always select the
unmangled WWID if mangled characters were found. This has been
thoroughly tested to yield equivalent results with the v4 code, while
being significantly simpler.

Changes v3 -> v4:

After the discussions following v3, changed the unmangling algorithm in
multiple ways. In patch 2/5:

1. non-ASCII UTF-8 is now considered "allowed". This fixes most issues
   with scsi_id.
2. strings that contain both an invalid character such as ',' and a '\xHH`
   sequence would cause libdm errors. They are sanitized by going through
   another pass, and substituting the invalid chars with '_'.

The discussion on v3 had revealed that it is not sufficient to just look
at multipathd's unmangling itself. Instead, we must consider how external
tools (in particular, scsi_id, and sg_inq before and after commit 2fe1452)
mangle a given string, and what the end result is after our unmangling.

Most importantly, no matter what the input is, the unmangled WWID that
multipathd eventually uses should not contain any `\xHH` sequences any
more, because that would lead to WWID mismatch when libdm mangles and
unmangles such a WWID string.

Therefore, with the help of an AI agent, I created another set of test
cases that include a simulated mangling step of all 3 tools. That is
patch 4/5. Analysis of the encountered problems led to patch 5/5, which
enforces the above principle to eliminate all '\xHH' sequences from the
WWIDs that multipathd uses internally, no matter whether they originate
from 3rd party tool mangling or were already part of the original device
WWID. This would actually improve the handling of not-mangled
"pathological"WWIDs, too, which would have caused errors in libdm in
earlier multipath-tools versions.

Of course, all this is rather theoretical, as the kind of "pathological"
WWIDs that cause issues with the unmangling algorithm are extremely rare
in practice.

Changes v2 -> v3:

* Patch 02: fix two issues suggested by Ben Marzinski; print warnings
  about characters with bit 7 set only on verbosity level 4
* Patch 03: add one more test showing that the unmangling algorithm
  does not depend on the order of unicode chars and \xHH sequences
  in the WWID. Kept Ben's Reviewed-by: in this patch.

Changes v1 -> v2:

* Patch 02: several fixes suggested by Ben Marzinski
* Patch 04: dropped, it would risk being killed by SIGBUS if multipath
  would truncate the wwids file while multipathd had it *** SUBJECT HERE ***

Martin Wilck (5):
  libmultipath: constify functions in wwid.c
  libmultipath: unmangle WWIDs if necessary
  multipath-tools tests: add test for WWID unmangling
  tests/wwid-unmangle: add mangle/unmangle round trip tests
  libmultipath: maybe_unmangle_wwid(): unmangle repeatedly

 libmultipath/discovery.c | 151 ++++++-
 libmultipath/discovery.h |   1 +
 libmultipath/wwids.c     |  19 +-
 libmultipath/wwids.h     |   6 +-
 tests/Makefile           |   5 +-
 tests/cmocka-compat.h    |   1 +
 tests/wwid-unmangle.c    | 942 +++++++++++++++++++++++++++++++++++++++
 7 files changed, 1105 insertions(+), 20 deletions(-)
 create mode 100644 tests/wwid-unmangle.c

-- 
2.56.1


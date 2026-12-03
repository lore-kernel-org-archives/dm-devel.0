Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319889;
	b=m8J+KdIut23Jq0PI5AFLdIqfbb132iQZgtn2YJNf3j0ULGl9onsrVLfLMCrdqAdzltTs
	 57kSZH4Fh+k9uAVRzARTbggBg+O6+jcHA1B6+vaD34JJiI3LD8tZAUCR+WqDtXi9UhECt
	 Il8KOPJMNZ5G9/2P77AO5pP5JDtUTQqCTaIIIvcJHJUoI8DEwYTAS4NUTt/tFneoILoY1
	 eICw5w6eLX4cxYjfoPvo0udj+tLwgSYie0bpI68PY/Jl4+vxDqQ4lsdreURmnqwKh8u8c
	 V5zfl1GnwdzhVSOo4HL0VAH7i8KhJCILY+D+z9hTm+O1R0cp94Yrp9kQ9BazQBHU0LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319889;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=1/M54RlSKPMtxYsQf3tbfJKj8vJRefe0Q3e5PcogQPM=;
	b=gRoVwP8T2ps/RUYwqIwoBNhex/RIwVnrEUiIaQS0vY1O16+eMYLpN28DqA70z4DzLbsD
	 1BTP36IBc5SQqpfo4EuoZFxXmmrOlm2pdBtXFnf0W/Qmtutcj3JxCraReFR/SkbCT2o/u
	 6x5wu9eT7k1q3Y3wP4KTcLdIzOQfRGUjBoBMH4hrC0VUy9LQyCafZ+R3RKgp5nefDk5yC
	 h3kkIjCyRWHL8lYqQPTaallKI1/4n3pKHpVz14jFN+EcC9nKV4OEvBC1QSEgT+tdpuzHZ
	 vchzQVd+8QAyMSs+w/at5eGKUfnY5OYBJNU++VSN+Jkf2VHsiNQ+KKhyvaaJdoqLLZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=WikBiUrd;
	arc=none smtp.remote-ip=188.68.63.98
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFD9606A32C;
	Thu,  3 Dec 2026 17:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEFD9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=WikBiUrd
Received: from mors-relay-2501.netcup.net (localhost [127.0.0.1])
	by mors-relay-2501.netcup.net (Postfix) with ESMTPS id 4jgMSD1TVCz6FkQ;
	Thu,  3 Dec 2026 18:43:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796319836;
	bh=OQHdK9Rk0uP65mEPQ5LFq5nGezMt7Sp/kdltxMT5CVk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=WikBiUrdUR4j1Zt8+3dzhPIIbHmLUvqObH/EOUp4Do6iwzPeYOP169WutA1oB8vW6
	 /rR2uJBNUVfyw9Wny1gvEEdfMP2vDpGs/92yqEixKjO7OYRKlM39Re5AI+T1Ba1kPj
	 bgjgCRQtz+zqoY5Cv4VCnROfZXMIqLft4162PI5gEi3qOd0vXpam2zEeG+X/iv9u+K
	 0YK7nbznJqR2JwFP+/Z/IoYLFgu07oVnUD3HurZ8ODIUiv4VNHTY5WvqJK1PHHOMZc
	 bY2jJKv0LKnPNQURk4MRS2+EYKgEYrZBHtvS0y/L5Jf3uLmihcr/h+uyQcyrWXEzfp
	 qc07Q+a9wDGtQ==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-2501.netcup.net (Postfix) with ESMTPS id 4jgMRp4KJqz4xyF;
	Thu,  3 Dec 2026 18:43:34 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jgMRn4Zsyz8sb7;
	Thu,  3 Dec 2026 18:43:33 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 8C8605FA02;
	Thu,  3 Dec 2026 18:43:28 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <785ea6f1-e016-4bb8-95f6-acd7961f0769@leemhuis.info>
Date: Thu, 3 Dec 2026 18:43:27 +0100
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] blk_update_request: NULL integrity complete_fn on loop via
 dm-crypt integrity:none
To: Yu Junzhe <junzheyu1@gmail.com>, Jens Axboe <axboe@kernel.dk>,
 Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
 Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 regressions@lists.linux.dev
References: <20261202091517.367-1-junzheyu1@gmail.com>
 <20261202105443.403-1-junzheyu1@gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <20261202105443.403-1-junzheyu1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: 
 <179631980906.3473408.15573439008719590166@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 8C8605FA02
X-NC-CID: ALpE1wlBUKUsq4hbYwR0c4gLL+vj0GJCE+eoObWb+MvKYF59v2w=

Thx for the report.

On 12/2/26 11:54, Yu Junzhe wrote:
> 
> Adding the stable and regression tracking lists because the same reproducer also crashes on 6.6.163, 6.1.193, 5.15.226, and 5.10.275.

FWIW, those 5.x.y versions are now EOL.
> The reproducer does not crash on 6.12.119, 6.18.65, or 7.4-rc5. Please assess whether a fix or backport is needed for the affected stable/LTS branches.
> 
> The original report and reproducer are in the parent message.
Given that you called this a regression, I assume it was not in earlier
6.6.y versions? So did you bisect? That likely will be needed unless
somebody comes around soon with an idea what's wrong.

Ciao, Thorsten

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579539;
	b=Vso8w6/j3N1lkRZA/p+0vTtHDkX16/tvKKEx05LlbUp4jozEmTdav08sHMDE5H0XvZm6
	 YkhvV3sRp4IRptECC07G9MqYv/wBR7Gz6qatqoc9VlxNBMrUofUq5YkvP21g6xB1rs8A5
	 8UAlSJ5j6qBSqgRYgUFWeZXIa5vznv9KgmBhpmtNnYhGI+pJq8lEq6gwA0nRAQcjBj1SE
	 vDaf9paJn0F0weF5F2t7W0N8YfMe4Cm+sAZ1IiGGf2ux7xNCvP0DjELlSf6vQywi1wzea
	 wABMZtNQ5rem8dRYLHuVQ+P+KpLrYTeZ05eOgUWsF31jtJ77TRWeNT0AHWCjMRWKoVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579539;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=BXGt/BIoKoAfebtt4+NOlstpwLBOidb7LG4RLZUEVFg=;
	b=KCgV+ihvDSi/KaZGrDHXOrrND2p7M7JvK2oH3jECOKG8SzGbEXMdL9NGBVRSPfblBfNe
	 kybmy4Ut3xyHfZY1TdBgCUkIkAZzHmc8h9uapHqkfrkpvUDFWDsd3fzcXlYQVzbrklOmu
	 eW+YkUKx8QXWFxvLXSucntZUsq9v08lS5sPxqcqO9SNBGDMmULPHp3syO48lXrTffz85H
	 T5cwxfmU7bBzszXNZrGEiKPn6KcuUmmWcV+DEo5QgMMqLMtoHElGF0cFXibWpd+pOEjZB
	 3DKKCOAdjXAZn/i2Dx336l0Ee37byhzmF+di6a1XJ7/vI/ecUftVdxQEmKcRCa0M0gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eGfUUmU3;
	arc=none smtp.remote-ip=95.215.58.105
Received: from mta1.migadu.com (out-105.mta1.migadu.com [95.215.58.105])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DAF606A321
	for <dm-devel@lists.linux.dev>; Sun,  6 Dec 2026 17:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26DAF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eGfUUmU3
X-Envelope-To: dm-devel@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ZAwN8Xe7tC0EPp3qbJMJJjoVPz0ldtQCvdOjPr3J4U0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796579537; v=1; x=1797184337;
 b=eGfUUmU3szNVF23MgKpytD3dGZB+jIARaFM6ilAUSrJhXoziL7E+jhmJyJAOXtZ5bDNYZEYm
 cp/pHQzinWeRD8dAaSXDucS45tkCgtxkVL+t5tY2QGzfmLqgPG2WjYMRUjI6p0YI/Ox8SEmNOMg
 qnaaNQbOTCKQYMO3DitmmciU=
X-Envelope-To: dm-devel@lists.linux.dev
Received: by mta11.migadu.com with ESMTPS id c9f63e14dcb41b22;
	Sun, 06 Dec 2026 17:52:17 +0000
X-Mizu-Trace-ID: c9f63e14dcb41b22
X-Migadu-Flow: FLOW_OUT
Message-ID: <57e2c5d5-4166-4dc9-b30c-e9964246b52f@linux.dev>
Date: Sun, 6 Dec 2026 17:52:12 +0000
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
Subject: Re: [PATCH v9 08/29] libmultipath: Add sysfs helpers
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-9-john.garry@linux.dev>
 <sashiko-outbox-204044@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204044@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/8/26 21:02, sashiko-bot@kernel.org wrote:
>> +static void mpath_iopolicy_update(enum mpath_iopolicy_e *iopolicy,
>> +		int new)
>> +{
>> +	int old = READ_ONCE(*iopolicy);
>> +
>> +	if (old == new)
>> +		return;
>> +
>> +	WRITE_ONCE(*iopolicy, new);
>> +
>> +	pr_info("iopolicy changed from %s to %s\n",
>> +		mpath_iopolicy_names[old],
>> +		mpath_iopolicy_names[new]);
>> +}
>> +
>> +bool mpath_iopolicy_store(enum mpath_iopolicy_e *iopolicy, const char *buf)
>> +{
>> +	int i;
>> +
>> +	for (i = 0; i < ARRAY_SIZE(mpath_iopolicy_names); i++) {
>> +		if (sysfs_streq(buf, mpath_iopolicy_names[i])) {
>> +			mpath_iopolicy_update(iopolicy, i);
>> +			return true;
>> +		}
>> +	}
>> +
>> +	return false;
>> +}
>> +EXPORT_SYMBOL_GPL(mpath_iopolicy_store);
> [Severity: Low]
> Can mpath_iopolicy_store() reuse mpath_iopolicy_parse(), and how can callers
> tell whether the policy actually changed?

Yeah, it should be possible to reuse that function with a bit of a rework.

scsi_mpath_device_iopolicy_store() returns 0 for an update, and an error 
code otherwise.

> 
> lib/multipath.c already defines mpath_iopolicy_parse() using
> __sysfs_match_string() to match against mpath_iopolicy_names[].  Also,
> because mpath_iopolicy_store() returns a bool that is true for any valid
> policy name even when old == new in mpath_iopolicy_update(), a sysfs store
> caller cannot both reject invalid strings with -EINVAL and avoid clearing
> cached paths and flushing requeue_work when the existing policy is written
> again.


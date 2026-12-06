Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579157;
	b=IMY1HFuTY3bw02k+DHrw8nuXB9Ysi5jdhwmBCHJuAJvyhquycM3jG6787+ipoeHX2loo
	 i9njcSIUZ+Qw0+VHKZO0zIkeW/9sHSHKtZGFLHs2OBJ4dPmDIHSSOVmELTh6n5zQD+RU4
	 o3ZoKvPNXkmXYqVZInQW7dCF9JMGyQZwVG/mbsIxEjJ7KG3US/GhLuhb7md0K9O1MtmX4
	 nT230VaIjhRQE4x8hKCTiGm/1mOy1VoDBPVdVrYhVIhipZmJhCsoZDm+FCKRMqZ1yxWNm
	 pT49vK3+68tOyLYXpRxFyFbDMoDW2BJsePAy/OdmEAkVHFHCyDpRyVkuXvOoxrhJrJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579157;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Tsy9ucBNg+q1vw+zBt1sJaWom3dEaCu/xWwWxIkLV1U=;
	b=QNqYLdC1mUOhKBfuazPRGrT+ojeIGB8Igwx/JInwWvJ20+LxA7JTqve2VdEwIXNC2ALE
	 NW1Q5pfxdo1W9L+8lIZ5YhVQ92+feK/rIPwq8viV3DrtwVeDaXSuXJb17WrGY0RKz7zFb
	 TTOCrXgqGSiKlWhKNfgValrngdWVMZ6odP2RdfcJeyJa6APp4Wid2ji84rGi7SFVVdpDV
	 sLTZM5nD3ur/su0zAZirKzxHb7gb3aaJE5dl8cAWOmlX/3fcPYBt9+PnJToclFW68zQyW
	 4/eNskWE3ZQg/yx0CIqBIRRtD8OkSLD/xC234sz8fOQk2Ld9tD3puR7tHp252ZOH2kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WV2rllWb;
	arc=none smtp.remote-ip=91.218.175.167
Received: from mta0.migadu.com (out-167.mta0.migadu.com [91.218.175.167])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74734606A31F
	for <dm-devel@lists.linux.dev>; Sun,  6 Dec 2026 17:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74734606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WV2rllWb
X-Envelope-To: dm-devel@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Bb74DV9zHRhLiGdN1sfqvO/DbLaZpEWH2IQyqZ5uMwY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796579152; v=1; x=1797183952;
 b=WV2rllWbCTw8ICut0TVKsvo1oGlq5WiYdf8MIJQS91EYefpaQZ00OARFqTHjCFkKizNNMewv
 8fUN561gC+yiziNTEwuApAKQNmno8ySTvhbRJNm++eeDPGNrLht+wiV881rP35fUiv8IA4itcmb
 MsuK1/hBGi1Lq/KPw3iRndqQ=
X-Envelope-To: dm-devel@lists.linux.dev
Received: by mta11.migadu.com with ESMTPS id 0e295c19fa656a75;
	Sun, 06 Dec 2026 17:45:52 +0000
X-Mizu-Trace-ID: 0e295c19fa656a75
X-Migadu-Flow: FLOW_OUT
Message-ID: <387d21a3-565c-42d2-bff2-1f3df9e7781a@linux.dev>
Date: Sun, 6 Dec 2026 17:45:51 +0000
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
Subject: Re: [PATCH v9 04/29] libmultipath: Add path selection support
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-5-john.garry@linux.dev>
 <sashiko-outbox-204058@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204058@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/8/26 21:07, sashiko-bot@kernel.org wrote:
> [ ... ]
>> +static inline bool mpath_path_is_optimized(struct mpath_head *mpath_head,
>> +				struct mpath_device *mpath_device)
>> +{
>> +	return mpath_head->mpdt->is_optimized(mpath_device);
>> +}
>> +
>> +static struct mpath_device *mpath_numa_path(struct mpath_head *mpath_head)
>> +{
>> +	int node = numa_node_id();
>> +	struct mpath_device *mpath_device;
>> +
>> +	mpath_device = srcu_dereference(mpath_head->current_path[node],
>> +					&mpath_head->srcu);
>> +	if (unlikely(!mpath_device))
>> +		return __mpath_find_path(mpath_head, node);
>> +	if (unlikely(mpath_path_is_disabled(mpath_head, mpath_device)))
>> +		return __mpath_find_path(mpath_head, node);
>> +	if (unlikely(!mpath_path_is_optimized(mpath_head, mpath_device)))
>> +		return __mpath_find_path(mpath_head, node);
>> +	return mpath_device;
>> +}
> [Severity: Medium]
> Should __mpath_find_path(), mpath_round_robin_path(), and
> mpath_queue_depth_path() check mpath_path_is_optimized() (or a callback
> returning enum mpath_access_state) instead of reading
> mpath_device->access_state directly?
> 
> mpath_numa_path() and mpath_device_set_live() call
> mpath_path_is_optimized(), which invokes mpath_head->mpdt->is_optimized(),
> whereas __mpath_find_path(), mpath_round_robin_path(), and
> mpath_queue_depth_path() inspect mpath_device->access_state. If a driver
> reports path optimization dynamically through .is_optimized() without
> updating mpath_device->access_state (or vice versa), the two checks
> disagree: when current_path[node] is non-optimized according to
> .is_optimized() but still has access_state set to MPATH_STATE_OPTIMIZED,
> mpath_numa_path() falls back to __mpath_find_path() on every I/O, and
> __mpath_find_path() treats that non-optimized path as optimized and can
> re-select it over a genuinely optimized path at a greater NUMA distance.

The driver must be consistent in setting the path state in 
mpath_device->access_state and value reported in 
mpath_head->mpdt->is_optimized(), which will happen with ALUA support.

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285028;
	b=2lNM/rSQ56hh5iWkTds366iSAzGYG6f55mRbOqDwKOJGYn/PbfRy8TSb8QyYtxn8X711
	 Bva5wyTNFiM7ucS18tChGZxx+mPmp7cRm3zbh2oKeNoBu/cgXqQtkUA6SnnTQxDwBJqB0
	 UAl2BQicmmz8+tM9jj9ipyNsc9CdufDuUhR9CcKIVB2LP6l7zJ1ejFkd24o4dLCUQ2skG
	 ymyjgwhHY/4LLTgevKeUYuEIPy57syqW+VLW89/rF4qbI+L+S3rBMfP3QSUWMMdD3II5f
	 PVKK1jD1SQqEIXPT7lpghy5V3pJ7+CguIGrNrz9j3qmKmzBUa/R9xc0jKC7hMRS8c7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285028;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=pamvxRHzJmthP7FmJXTgZYCzrPrPyLLwCiYoJGGKvbk=;
	b=RM8d2JmM48Cz6SL2qRvCa2x4uLxehM/q4SsKTqc2KrSPNVVyutSC77mgBtfl6pT0oxkq
	 NzdyC+qt2dh6CcFNnIL+b6it515+ZiwgeVB/+1Ym978qYUinG20KFt+QAYs7oMwMDv/D6
	 ceh4OGvMMHZnefhPylhP/zYHjwxC03F0o+uAM/DWRpeHPN3PtTX31zmA9Owj02TrIDqVb
	 2+jV3+gdrWByeJgCAW1+HOMGl5ug0BxnE6zOCaeWPrPeGjynjOUBBPfPykcHzAxtx+NBY
	 JWT8PwYpnKv39JgLqom/GuTTXXesXbTIxCoRc9VF+uiTmLE9VFIMD5IiaG2T/Oo14hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ncocAZZR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UAqlnPwi;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=RZ2tWsCi;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ic4UCA6L;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECC8606A32C
	for <dm-devel@lists.linux.dev>; Thu,  3 Dec 2026 08:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECC8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ncocAZZR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UAqlnPwi;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=RZ2tWsCi;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ic4UCA6L
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id C091F34376;
	Thu,  3 Dec 2026 08:03:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796285026; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pamvxRHzJmthP7FmJXTgZYCzrPrPyLLwCiYoJGGKvbk=;
	b=ncocAZZR9taKUhHsvE88CXu331vvWzDVQ1yTRzH1PG1IlVYuklnq0rbZttvywKb9dpxI2J
	te+XNZcssAtS/PdwafjH6r4wnBlb6iJ57TQVYNDWmWJ15CWbWbAlXGHVax0++dFPPp5yIJ
	XOI74Ylnr7EeobZBecz33Ph7CheIBoo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796285026;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pamvxRHzJmthP7FmJXTgZYCzrPrPyLLwCiYoJGGKvbk=;
	b=UAqlnPwidYs62MrO/DuJDXtsZVnk1nhMBSJmAyxhNb8DWi6ldRpLpGevaEBQQn3IW2EwmY
	20knSbYqgwpuIdDA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=RZ2tWsCi;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Ic4UCA6L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796285024; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pamvxRHzJmthP7FmJXTgZYCzrPrPyLLwCiYoJGGKvbk=;
	b=RZ2tWsCiIWppouhoSKILWBU/PCa0h/rj4Tb9kadMsTS9YuXHr2UF3eUeWDRK/07gbZtfvC
	Ids6cq+I7L4I3Xhe8c3UuapQgBkFNM3d9kOP5K2A4c13BMJv8OBCT0ejS4E5pRVM9mDGuu
	7wIiXH4sg8JA8M4urUNSDCISbnTPWp4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796285024;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pamvxRHzJmthP7FmJXTgZYCzrPrPyLLwCiYoJGGKvbk=;
	b=Ic4UCA6LQdSHhuIoy/cCWK3W/97YicI/gKvGxEAIpjoK/TDUxnv0KCtSfT8nkKf3vQQcny
	xWbSUP5QHUcnMsBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2A351134F6;
	Thu,  3 Dec 2026 08:03:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 7v8TOV8iEWvbCAAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 03 Dec 2026 08:03:44 +0000
Message-ID: <479362c5-864f-491b-8e9a-beb851e9ec4d@suse.de>
Date: Thu, 3 Dec 2026 09:03:43 +0100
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
Subject: Re: [PATCH 3/3] dm zoned: fix the search for the secondary superblock
To: Yingjie Wang <x-professor@outlook.com>, Alasdair Kergon <agk@redhat.com>,
 Mike Snitzer <snitzer@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Damien Le Moal <dlemoal@kernel.org>, Dan Carpenter <error27@gmail.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <20261130161425.3535695-1-x-professor@outlook.com>
 <20261130161714.3536812-1-x-professor@outlook.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261130161714.3536812-1-x-professor@outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: C091F34376
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	URIBL_BLOCKED(0.00)[outlook.com:email,suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	FREEMAIL_TO(0.00)[outlook.com,redhat.com,kernel.org];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_EQ_ADDR_SOME(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com,outlook.com];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[lists.linux.dev,vger.kernel.org,kernel.org,gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[10];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,outlook.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.50

On 11/30/26 5:17 PM, Yingjie Wang wrote:
> If the primary superblock of a volume formatted with dmzadm is
> corrupted, dmz_lookup_secondary_sb() fails to find the valid secondary
> one in two cases:
> 
>   - After the first iteration, sb[1].block is advanced to the next zone,
>     but sb[1].zone is set to the zone that was just examined.  Unless
>     the superblock is in the first zone that is searched, dmz_check_sb()
>     then rejects it because it does not appear to be in the right zone.
>     With 256 MiB zones, this affects volumes larger than about 8.8 TB,
>     which need more than one zone per metadata set:
> 
>       Invalid superblock position (is 131072 expected 65536)
> 
>   - The number of random zones is used as the limit.  With multiple
>     devices, the metadata is on the cache device instead, and nothing is
>     searched at all if the zoned devices have no random zones.  Commit
>     b38c0ad57f8e ("dm zoned: Fix metadata zone size check") fixed the
>     same problem in dmz_check_sb().
> 
> Set the block and the zone together at the start of each iteration, and
> use the number of cache zones if there are multiple devices.
> 
> This depends on the previous patch, which rejects superblocks that must
> not be used for recovery.
> 
> Fixes: a92fbc446d1a ("dm zoned: convert to xarray")
> Fixes: 34f5affd04c4 ("dm zoned: separate random and cache zones")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yingjie Wang <x-professor@outlook.com>
> ---
>   drivers/md/dm-zoned-metadata.c | 13 ++++++-------
>   1 file changed, 6 insertions(+), 7 deletions(-)
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

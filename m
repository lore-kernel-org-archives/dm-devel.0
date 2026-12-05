Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513731;
	b=U6Evi17pITRyqlgzZy/aZid0/+72FDn2sjPM7vjJcjRXQd6GVBi/G9dCbFniJuDrTvGe
	 ovhJnAlRG/rV2WIZqm0k31RJwctdMRos7bqBpdAE+UFK9W4TXNoCyFiIWXwke62NSJVZE
	 //xEvSoN7vaOPXqePzNG10bR9dH24MxZMcG7e4Ij23N8LruTFZHEwls95fSoh0fJsgRP2
	 uvj+7yW3Q2qDQwKmrAOuhTgjXynl46/ULCi3Yibk8e3W7zXVO7ESuJ8NjEwZFOa4aK1Ll
	 8mM4kdOwQRkdP+QhE684x92i3oJ9tGVicrqvtlb9se5OL7H7n9I1grQkhfRVjYp+w4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513731;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=SkIvspbBLqGTeNMR3/H9k1L2QnV+hRtShgJ8p6nGZVU=;
	b=2yXfSERQuJ14POHOwC7+faiE/IhAYQdQXZYepaECJWnxql74J/8smqoEZSxodKgY773I
	 0UmcitcVd8X7GvfNXIloFTHjN+5+cBFugIGqbPA92jKEQTadoAtkXj9Pr/ZB+Ms5WcEyN
	 XSF32HkkALx7r5Gi5OKzG26ieTUHDe568rhdgPqzycs8n8cHXSDef31XgLiE0jXH8IB1p
	 UrHj8BmjPsFf4jExFqwAUbWqV3alGIJJiCfzoXkvxDUcxAtwvRZV9CR4rwu0Qsh9ONmHz
	 tJw7jTes924AqU6rjoG/dvOPJOqHz8Zwlmucr049tdKTlnGRJtQsr3kegb0c04Kh0BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Co5/wElL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FD6606A31F;
	Sat,  5 Dec 2026 23:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Co5/wElL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39A3F1F0092B;
	Sat,  5 Dec 2026 23:35:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796513730;
	bh=SkIvspbBLqGTeNMR3/H9k1L2QnV+hRtShgJ8p6nGZVU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Co5/wElLnHQam2cwS1mvt81GM3/0gbyMqdkmG/yW6DDEyKttsPwMpnWRgzzrM56gJ
	 zoEvH/SR5RE99n1xRltHkq/vmaSQnC/ie6OqSlc80XxnbXJvlc8eQAJlo39RMWo4yU
	 tT5SV06pUQfsgK/sE6eUjzT0cy7jhb+2D1ZjLn4DYISC3PaF8nfT599PqeblM0+Tkl
	 UVsmYm+7z3u7Kybo2AQm1k/Gt9ruvCAB3gjGAlWRyepCcOCAWOxLHFvhQIAH/6+BbD
	 doshhQqyjO4al5Wa8D3ZNr6HMAE45tc2SHGt1edS0tD/NBI/1grcv3jldIMmB103lC
	 QFPZi1uFrIPjw==
Message-ID: <94316689-90c7-4284-a35c-fdffb6fa3a8c@kernel.org>
Date: Sun, 6 Dec 2026 08:35:27 +0900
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
Subject: Re: [PATCH v2 3/3] dm zoned: handle labels that are not
 NUL-terminated
To: Yingjie Wang <x-professor@outlook.com>, Alasdair Kergon <agk@redhat.com>,
 Mike Snitzer <snitzer@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Hannes Reinecke <hare@suse.de>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <20261203090240.1180833-1-x-professor@outlook.com>
 <20261203090306.1181043-1-x-professor@outlook.com>
 <68eb8bee-1ab7-483d-a589-8dbd65ef3e64@kernel.org>
 <20261205062130.2080494-1-x-professor@outlook.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261205062130.2080494-1-x-professor@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/5/26 15:21, Yingjie Wang wrote:
> Hi Damien,
> 
> On 12/4/26 16:42, Damien Le Moal wrote:
>>>  		if (strlen(zmd->label) &&
>>>  		    memcmp(zmd->label, sb->dmz_label, BDEVNAME_SIZE)) {
>>> -			dmz_dev_err(dev, "mismatching DM-Zoned label, is %s expected %s",
>>> +			dmz_dev_err(dev, "mismatching DM-Zoned label, is %.32s expected %s",
>>
>> The copy of the label is at most BDEVNAME_SIZE, so the +1 char is always NUL and
>> this change is not needed.
>>
>>>  				    sb->dmz_label, zmd->label);
> 
> The %.32s is for sb->dmz_label, the label in the superblock being
> checked, not for the copy in zmd->label.  sb->dmz_label is the 32-byte
> field in the metadata block, so if the label on disk uses all 32 bytes,
> %s reads on into the UUIDs and reserved bytes after it, and past the end
> of the block if none of them is zero.  That is the second report in the
> commit message.
> 
> zmd->label is NUL-terminated thanks to the extra byte, so it is still
> printed with %s.

Doh! I missed that. So this is good as is.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>


-- 
Damien Le Moal
Western Digital Research

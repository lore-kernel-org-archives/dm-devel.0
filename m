Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914380;
	b=JdgsoCQXz8H3kbfGHMUkrg8nA4pGPzroQsewnW+K+3DkU5rkozX7upaKEPilJA/TvB0D
	 Id6+p/2CQiq73czEpFfjUowwRALHmw74UQ4AyIiY2ac3i2fb0kHm/vfjD7bH7Cv0MHykm
	 rgQK8DQ9BTCqV9u5CHOqsXZ9CwJs6743mNflTmGpfWRLPnk7/J6T4qBHCQ/ZVPIIiqeTi
	 vu+5ZlDwtahynT+KnofDMEkjs5C4aTRy1lHnkVOqy0nm6fakGXQ4qxKViwm81e3Ww8TwI
	 kdMCN7RY2JuSCY6quyPqEUKL0k8FfrlXovfSFg48oRgf2dD/FcOBizQvj+tBUJDo8ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914380;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=NMECMT3HG0UNTrw9l0tD1lO8KEzMEfY0Ys4Ngzfdx1KHes19Boe9bLmzLxms3z0ZQcl5
	 IS0TTy7+ThRdwCScNUB4uqQTbGkanij8GvxlsbaPWwgrq4X554VfYltsYA69JQoL0th7c
	 ReZI2tkuLdFDh6yxETZk0AGXEYvfugszNE6aJiZozdg03FlRoRvKexs3dEnYwTRyGWSZw
	 SOgxCtwpM6t8deAJ9qpk6bkWQaI5laa7uTnmH8YBB/0REMwk+4jhi385XFtlZEh2/Pf5J
	 KolJRmFbjZE/bWb1HBlJG6PdFzeLW0lTqQ3ICRCqLScfZJO7yx/3OCdSQRCx5FcN6MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0938C606A32D
	for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 14:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0938C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 87D7568D0D; Thu, 10 Dec 2026 15:52:56 +0100 (CET)
Date: Thu, 10 Dec 2026 15:52:56 +0100
From: Christoph Hellwig <hch@lst.de>
To: Alexander Ivanov <alexander.ivanov@virtuozzo.com>
Cc: Jens Axboe <axboe@kernel.dk>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev
Subject: Re: [PATCH] block: fix segment count of a gapped discard on a
 single-range queue
Message-ID: <20261210145256.GB6672@lst.de>
References: <20261208-discard-gap-segments-v1-1-042ab4a0e874@virtuozzo.com>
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
In-Reply-To: <20261208-discard-gap-segments-v1-1-042ab4a0e874@virtuozzo.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
